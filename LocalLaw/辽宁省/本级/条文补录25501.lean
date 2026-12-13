import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《辽宁省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e5424dc2d47
原文节选
第十八条（节选）　公路养护工作应当按照国家和省交通运输主管部门规定
明示依据与义务适用事项
-/
def check_fd7c93069473_18 : Rule :=
  ⟨"公路养护工作", "国家和省交通运输主管部门规定", "应当按照", .direct⟩
theorem rule_fd7c93069473_18 (e : Evidence) :
    documented check_fd7c93069473_18 e = true ↔ e.sameVersion = true ∧ e.inScope check_fd7c93069473_18.matter = .yes ∧
      e.identified check_fd7c93069473_18.basis = .yes ∧ e.fits check_fd7c93069473_18.matter check_fd7c93069473_18.basis = .yes ∧
      condition check_fd7c93069473_18.mode e = true ∧ e.performed check_fd7c93069473_18.basis check_fd7c93069473_18.action = .yes :=
  documented_iff check_fd7c93069473_18 e
example : tests check_fd7c93069473_18 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《辽宁省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701723a56c2571874
原文节选
第十九条（节选）　生产的林木种子应当按照国家规定
明示依据与义务适用事项
-/
def check_ad0f5e45c51b_19 : Rule :=
  ⟨"生产的林木种子", "国家规定", "应当按照", .direct⟩
theorem rule_ad0f5e45c51b_19 (e : Evidence) :
    documented check_ad0f5e45c51b_19 e = true ↔ e.sameVersion = true ∧ e.inScope check_ad0f5e45c51b_19.matter = .yes ∧
      e.identified check_ad0f5e45c51b_19.basis = .yes ∧ e.fits check_ad0f5e45c51b_19.matter check_ad0f5e45c51b_19.basis = .yes ∧
      condition check_ad0f5e45c51b_19.mode e = true ∧ e.performed check_ad0f5e45c51b_19.basis check_ad0f5e45c51b_19.action = .yes :=
  documented_iff check_ad0f5e45c51b_19 e
example : tests check_ad0f5e45c51b_19 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《辽宁省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172930c5de80d00
原文节选
第二十条（节选）　监狱、看守所、强制隔离戒毒所、拘留所、社区矫正机构、司法所应当按照各自职责
明示依据与义务适用事项
-/
def check_5723ff26baf8_20 : Rule :=
  ⟨"监狱、看守所、强制隔离戒毒所、拘留所、社区矫正机构、司法所", "各自职责", "应当按照", .direct⟩
theorem rule_5723ff26baf8_20 (e : Evidence) :
    documented check_5723ff26baf8_20 e = true ↔ e.sameVersion = true ∧ e.inScope check_5723ff26baf8_20.matter = .yes ∧
      e.identified check_5723ff26baf8_20.basis = .yes ∧ e.fits check_5723ff26baf8_20.matter check_5723ff26baf8_20.basis = .yes ∧
      condition check_5723ff26baf8_20.mode e = true ∧ e.performed check_5723ff26baf8_20.basis check_5723ff26baf8_20.action = .yes :=
  documented_iff check_5723ff26baf8_20 e
example : tests check_5723ff26baf8_20 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《辽宁省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01723aeed88112d6
原文节选
第十六条（节选）　畜禽定点屠宰厂、点屠宰畜禽，应当符合国家规定
明确适用的标准或规范
-/
def check_c7178334f4ab_16 : Rule :=
  ⟨"畜禽定点屠宰厂、点屠宰畜禽，", "国家规定", "应当符合", .direct⟩
theorem rule_c7178334f4ab_16 (e : Evidence) :
    documented check_c7178334f4ab_16 e = true ↔ e.sameVersion = true ∧ e.inScope check_c7178334f4ab_16.matter = .yes ∧
      e.identified check_c7178334f4ab_16.basis = .yes ∧ e.fits check_c7178334f4ab_16.matter check_c7178334f4ab_16.basis = .yes ∧
      condition check_c7178334f4ab_16.mode e = true ∧ e.performed check_c7178334f4ab_16.basis check_c7178334f4ab_16.action = .yes :=
  documented_iff check_c7178334f4ab_16 e
example : tests check_c7178334f4ab_16 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《辽宁省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d2a5e24399c
原文节选
第五条（节选）　省、市、县（含县级市、区，下同）人民政府及其部门、人民法院、人民检察院、人民团体和其他社会组织，应当按照职责分工
明示依据与义务适用事项
-/
def check_6eb7027b236e_5 : Rule :=
  ⟨"省、市、县（含县级市、区，下同）人民政府及其部门、人民法院、人民检察院、人民团体和其他社会组织，", "职责分工", "应当按照", .direct⟩
theorem rule_6eb7027b236e_5 (e : Evidence) :
    documented check_6eb7027b236e_5 e = true ↔ e.sameVersion = true ∧ e.inScope check_6eb7027b236e_5.matter = .yes ∧
      e.identified check_6eb7027b236e_5.basis = .yes ∧ e.fits check_6eb7027b236e_5.matter check_6eb7027b236e_5.basis = .yes ∧
      condition check_6eb7027b236e_5.mode e = true ∧ e.performed check_6eb7027b236e_5.basis check_6eb7027b236e_5.action = .yes :=
  documented_iff check_6eb7027b236e_5 e
example : tests check_6eb7027b236e_5 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《辽宁省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b34c496217f81
原文节选
第十四条（节选）　公安机关和卫生健康、应急管理、市场监管、药品监管等部门应当按照各自职责
明示依据与义务适用事项
-/
def check_cb6b65fc9be5_14 : Rule :=
  ⟨"公安机关和卫生健康、应急管理、市场监管、药品监管等部门", "各自职责", "应当按照", .direct⟩
theorem rule_cb6b65fc9be5_14 (e : Evidence) :
    documented check_cb6b65fc9be5_14 e = true ↔ e.sameVersion = true ∧ e.inScope check_cb6b65fc9be5_14.matter = .yes ∧
      e.identified check_cb6b65fc9be5_14.basis = .yes ∧ e.fits check_cb6b65fc9be5_14.matter check_cb6b65fc9be5_14.basis = .yes ∧
      condition check_cb6b65fc9be5_14.mode e = true ∧ e.performed check_cb6b65fc9be5_14.basis check_cb6b65fc9be5_14.action = .yes :=
  documented_iff check_cb6b65fc9be5_14 e
example : tests check_cb6b65fc9be5_14 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《辽宁省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b34c496217f81
原文节选
第十九条（节选）　邮政、快递等物流经营单位应当按照国家有关规定
明示依据与义务适用事项
-/
def check_cb6b65fc9be5_19 : Rule :=
  ⟨"邮政、快递等物流经营单位", "国家有关规定", "应当按照", .direct⟩
theorem rule_cb6b65fc9be5_19 (e : Evidence) :
    documented check_cb6b65fc9be5_19 e = true ↔ e.sameVersion = true ∧ e.inScope check_cb6b65fc9be5_19.matter = .yes ∧
      e.identified check_cb6b65fc9be5_19.basis = .yes ∧ e.fits check_cb6b65fc9be5_19.matter check_cb6b65fc9be5_19.basis = .yes ∧
      condition check_cb6b65fc9be5_19.mode e = true ∧ e.performed check_cb6b65fc9be5_19.basis check_cb6b65fc9be5_19.action = .yes :=
  documented_iff check_cb6b65fc9be5_19 e
example : tests check_cb6b65fc9be5_19 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
