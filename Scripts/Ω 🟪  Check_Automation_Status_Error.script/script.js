<script runat="server">
  Platform.Load("Core", "1");

  function getStatusName(status) {
    switch (status) {
      case -1: return 'Error';
      case 0: return 'Building error';
      case 1: return 'Building';
      case 2: return 'Ready';
      case 3: return 'Running';
      case 4: return 'Paused';
      case 5: return 'Stopped';
      case 6: return 'Scheduled';
      case 7: return 'Awaiting trigger';
      case 8: return 'Inactive trigger';
      default: return 'Unknown status';
    }
  }

  var api = new Script.Util.WSProxy();
  var automationDE = DataExtension.Init("6D773E65-B8AA-4995-9FEE-430BADA0C8EF");
  var data = automationDE.Rows.Retrieve();
  
  var cols = ["CustomerKey", "Status"];
  var filter = {
    Property: "CustomerKey",
    SimpleOperator: "equals"
  };
  
  for (var i = 0; i < data.length; i++) {
    filter["Value"] = data[i].Key;

    var result = api.retrieve("AutomationInstance", cols, filter);
    var status = getStatusName(result.Results[0].Status);
    var res = Platform.Function.UpdateData("Automation_Notification_For_Error", ["Key"], [data[i].Key], ["Status"], [status]);
  }
</script>