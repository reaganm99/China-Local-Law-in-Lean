import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《临夏回族自治州供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f74b7a3624e34
原文节选
第二十二条（节选）　热用户应当按照合同约定及时交纳用热费用。
转引依据与办理记录
-/
def check_81004d15fdac_22 : Rule :=
  ⟨"热用户应当", "合同约定", "及时交纳用热费用", .direct⟩
theorem rule_81004d15fdac_22 (e : Evidence) :
    documented check_81004d15fdac_22 e = true ↔ e.sameVersion = true ∧ e.inScope check_81004d15fdac_22.matter = .yes ∧
      e.identified check_81004d15fdac_22.basis = .yes ∧ e.fits check_81004d15fdac_22.matter check_81004d15fdac_22.basis = .yes ∧
      condition check_81004d15fdac_22.mode e = true ∧ e.performed check_81004d15fdac_22.basis check_81004d15fdac_22.action = .yes :=
  documented_iff check_81004d15fdac_22 e
example : tests check_81004d15fdac_22 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《临夏回族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b04570f4a07f1
原文节选
第二条（节选）　国家重点保护野生植物依照法律、行政法规的有关规定执行。
转引依据与办理记录
-/
def check_c4951651c347_2 : Rule :=
  ⟨"国家重点保护野生植物", "法律、行政法规的有关规定", "执行", .direct⟩
theorem rule_c4951651c347_2 (e : Evidence) :
    documented check_c4951651c347_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_c4951651c347_2.matter = .yes ∧
      e.identified check_c4951651c347_2.basis = .yes ∧ e.fits check_c4951651c347_2.matter check_c4951651c347_2.basis = .yes ∧
      condition check_c4951651c347_2.mode e = true ∧ e.performed check_c4951651c347_2.basis check_c4951651c347_2.action = .yes :=
  documented_iff check_c4951651c347_2 e
example : tests check_c4951651c347_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《临夏回族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b04570f4a07f1
原文节选
第三十九条（节选）　自治州人民政府可以依照本条例制定实施办法。
转引依据与办理记录
-/
def check_c4951651c347_39 : Rule :=
  ⟨"自治州人民政府可以", "本条例", "制定实施办法", .direct⟩
theorem rule_c4951651c347_39 (e : Evidence) :
    documented check_c4951651c347_39 e = true ↔ e.sameVersion = true ∧ e.inScope check_c4951651c347_39.matter = .yes ∧
      e.identified check_c4951651c347_39.basis = .yes ∧ e.fits check_c4951651c347_39.matter check_c4951651c347_39.basis = .yes ∧
      condition check_c4951651c347_39.mode e = true ∧ e.performed check_c4951651c347_39.basis check_c4951651c347_39.action = .yes :=
  documented_iff check_c4951651c347_39 e
example : tests check_c4951651c347_39 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《临夏回族自治州城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b723a9576cea
原文节选
第二条（节选）　公共交通、道路客货运输车辆、特种车辆等专用停车设施的规划、建设、使用、管理及其机动车停车管理、服务等活动，依照有关法律法规以及国家和本省的有关规定执行。
转引依据与办理记录
-/
def check_2801b7164ddf_2 : Rule :=
  ⟨"公共交通、道路客货运输车辆、特种车辆等专用停车设施的规划、建设、使用、管理及其机动车停车管理、服务等活动，", "有关法律法规以及国家和本省的有关规定", "执行", .direct⟩
theorem rule_2801b7164ddf_2 (e : Evidence) :
    documented check_2801b7164ddf_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_2801b7164ddf_2.matter = .yes ∧
      e.identified check_2801b7164ddf_2.basis = .yes ∧ e.fits check_2801b7164ddf_2.matter check_2801b7164ddf_2.basis = .yes ∧
      condition check_2801b7164ddf_2.mode e = true ∧ e.performed check_2801b7164ddf_2.basis check_2801b7164ddf_2.action = .yes :=
  documented_iff check_2801b7164ddf_2 e
example : tests check_2801b7164ddf_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《临夏回族自治州城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b723a9576cea
原文节选
第二十三条（节选）　经营性停车设施的经营者应当依法办理相关经营手续，需要备案登记的，应当按照法律法规规定备案登记。
转引依据与办理记录
-/
def check_2801b7164ddf_23 : Rule :=
  ⟨"经营性停车设施的经营者应当依法办理相关经营手续，需要备案登记的，应当", "法律法规规定", "备案登记", .direct⟩
theorem rule_2801b7164ddf_23 (e : Evidence) :
    documented check_2801b7164ddf_23 e = true ↔ e.sameVersion = true ∧ e.inScope check_2801b7164ddf_23.matter = .yes ∧
      e.identified check_2801b7164ddf_23.basis = .yes ∧ e.fits check_2801b7164ddf_23.matter check_2801b7164ddf_23.basis = .yes ∧
      condition check_2801b7164ddf_23.mode e = true ∧ e.performed check_2801b7164ddf_23.basis check_2801b7164ddf_23.action = .yes :=
  documented_iff check_2801b7164ddf_23 e
example : tests check_2801b7164ddf_23 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《临夏回族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a578d3273ec0
原文节选
第二十八条（节选）　自治州、县（市）人民政府应当整合黄河文化资源，按照相关规划与规定要求，依法推进落实黄河国家文化公园临夏段建设任务，突出彩陶文化、大禹文化、花儿文化、化石文化、石窟文化、牡丹文化、渡口文化等特色黄河文化资源，构建黄河文化标识体系，推进文化临夏建设。
转引依据与办理记录
-/
def check_0ad06c494d1c_28 : Rule :=
  ⟨"自治州、县（市）人民政府应当整合黄河文化资源，", "相关规划与规定要求", "依法推进落实黄河国家文化公园临夏段建设任务，突出彩陶文化、大禹文化、花儿文化、化石文化、石窟文化、牡丹文化、渡口文化等特色黄河文化资源，构建黄河文化标识体系，推进文化临夏建设", .direct⟩
theorem rule_0ad06c494d1c_28 (e : Evidence) :
    documented check_0ad06c494d1c_28 e = true ↔ e.sameVersion = true ∧ e.inScope check_0ad06c494d1c_28.matter = .yes ∧
      e.identified check_0ad06c494d1c_28.basis = .yes ∧ e.fits check_0ad06c494d1c_28.matter check_0ad06c494d1c_28.basis = .yes ∧
      condition check_0ad06c494d1c_28.mode e = true ∧ e.performed check_0ad06c494d1c_28.basis check_0ad06c494d1c_28.action = .yes :=
  documented_iff check_0ad06c494d1c_28 e
example : tests check_0ad06c494d1c_28 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《临夏回族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a578d3273ec0
原文节选
第三十六条（节选）　自治州人民政府及其有关部门在编制涉及黄河文化保护的相关规划时，应当加强与三市（州）人民政府及其有关部门的沟通，根据黄河文化保护传承弘扬规划要求，做好规划目标的协调统一和规划措施的相互衔接，共同推进黄河文化区域一体化保护。
转引依据与办理记录
-/
def check_0ad06c494d1c_36 : Rule :=
  ⟨"自治州人民政府及其有关部门在编制涉及黄河文化保护的相关规划时，应当加强与三市（州）人民政府及其有关部门的沟通，", "黄河文化保护传承弘扬规划要求", "做好规划目标的协调统一和规划措施的相互衔接，共同推进黄河文化区域一体化保护", .direct⟩
theorem rule_0ad06c494d1c_36 (e : Evidence) :
    documented check_0ad06c494d1c_36 e = true ↔ e.sameVersion = true ∧ e.inScope check_0ad06c494d1c_36.matter = .yes ∧
      e.identified check_0ad06c494d1c_36.basis = .yes ∧ e.fits check_0ad06c494d1c_36.matter check_0ad06c494d1c_36.basis = .yes ∧
      condition check_0ad06c494d1c_36.mode e = true ∧ e.performed check_0ad06c494d1c_36.basis check_0ad06c494d1c_36.action = .yes :=
  documented_iff check_0ad06c494d1c_36 e
example : tests check_0ad06c494d1c_36 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《临夏回族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a578d3273ec0
原文节选
第四十五条（节选）　黄河文化保护专项基金依照法律法规的规定使用和管理，接受社会监督。
转引依据与办理记录
-/
def check_0ad06c494d1c_45 : Rule :=
  ⟨"黄河文化保护专项基金", "法律法规的规定", "使用和管理，接受社会监督", .direct⟩
theorem rule_0ad06c494d1c_45 (e : Evidence) :
    documented check_0ad06c494d1c_45 e = true ↔ e.sameVersion = true ∧ e.inScope check_0ad06c494d1c_45.matter = .yes ∧
      e.identified check_0ad06c494d1c_45.basis = .yes ∧ e.fits check_0ad06c494d1c_45.matter check_0ad06c494d1c_45.basis = .yes ∧
      condition check_0ad06c494d1c_45.mode e = true ∧ e.performed check_0ad06c494d1c_45.basis check_0ad06c494d1c_45.action = .yes :=
  documented_iff check_0ad06c494d1c_45 e
example : tests check_0ad06c494d1c_45 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
