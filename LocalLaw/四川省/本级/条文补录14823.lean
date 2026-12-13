import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《四川省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164361906ef75bd
原文节选
第九条（节选）　审定办法按照国家和省农业主管部门相关规定执行。
转引依据与办理记录
-/
def check_8eec834cef52_9 : Rule :=
  ⟨"审定办法", "国家和省农业主管部门相关规定", "执行", .direct⟩
theorem rule_8eec834cef52_9 (e : Evidence) :
    documented check_8eec834cef52_9 e = true ↔ e.sameVersion = true ∧ e.inScope check_8eec834cef52_9.matter = .yes ∧
      e.identified check_8eec834cef52_9.basis = .yes ∧ e.fits check_8eec834cef52_9.matter check_8eec834cef52_9.basis = .yes ∧
      condition check_8eec834cef52_9.mode e = true ∧ e.performed check_8eec834cef52_9.basis check_8eec834cef52_9.action = .yes :=
  documented_iff check_8eec834cef52_9 e
example : tests check_8eec834cef52_9 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《四川省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164361906ef75bd
原文节选
第十条（节选）　品种特异性、一致性、稳定性测试由申请者自主开展，或者委托国务院农业主管部门授权的测试机构开展，具体办法按照国务院农业主管部门的规定执行。
转引依据与办理记录
-/
def check_8eec834cef52_10 : Rule :=
  ⟨"品种特异性、一致性、稳定性测试由申请者自主开展，或者委托国务院农业主管部门授权的测试机构开展，具体办法", "国务院农业主管部门的规定", "执行", .direct⟩
theorem rule_8eec834cef52_10 (e : Evidence) :
    documented check_8eec834cef52_10 e = true ↔ e.sameVersion = true ∧ e.inScope check_8eec834cef52_10.matter = .yes ∧
      e.identified check_8eec834cef52_10.basis = .yes ∧ e.fits check_8eec834cef52_10.matter check_8eec834cef52_10.basis = .yes ∧
      condition check_8eec834cef52_10.mode e = true ∧ e.performed check_8eec834cef52_10.basis check_8eec834cef52_10.action = .yes :=
  documented_iff check_8eec834cef52_10 e
example : tests check_8eec834cef52_10 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《四川省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f1c5c6082
原文节选
第七条（节选）　对在农村扶贫开发中做出突出成绩的单位和个人，按照国家和省相关规定予以表彰。
转引依据与办理记录
-/
def check_e3cbfb10407a_7 : Rule :=
  ⟨"对在农村扶贫开发中做出突出成绩的单位和个人，", "国家和省相关规定", "予以表彰", .direct⟩
theorem rule_e3cbfb10407a_7 (e : Evidence) :
    documented check_e3cbfb10407a_7 e = true ↔ e.sameVersion = true ∧ e.inScope check_e3cbfb10407a_7.matter = .yes ∧
      e.identified check_e3cbfb10407a_7.basis = .yes ∧ e.fits check_e3cbfb10407a_7.matter check_e3cbfb10407a_7.basis = .yes ∧
      condition check_e3cbfb10407a_7.mode e = true ∧ e.performed check_e3cbfb10407a_7.basis check_e3cbfb10407a_7.action = .yes :=
  documented_iff check_e3cbfb10407a_7 e
example : tests check_e3cbfb10407a_7 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《四川省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f36017494cbd7bf0187
原文节选
第三十三条（节选）　一级至四级工伤职工保留劳动人事关系，退出工作岗位，按照国家规定享受相关待遇。
转引依据与办理记录
-/
def check_0b3ea3538ae3_33 : Rule :=
  ⟨"一级至四级工伤职工保留劳动人事关系，退出工作岗位，", "国家规定", "享受相关待遇", .direct⟩
theorem rule_0b3ea3538ae3_33 (e : Evidence) :
    documented check_0b3ea3538ae3_33 e = true ↔ e.sameVersion = true ∧ e.inScope check_0b3ea3538ae3_33.matter = .yes ∧
      e.identified check_0b3ea3538ae3_33.basis = .yes ∧ e.fits check_0b3ea3538ae3_33.matter check_0b3ea3538ae3_33.basis = .yes ∧
      condition check_0b3ea3538ae3_33.mode e = true ∧ e.performed check_0b3ea3538ae3_33.basis check_0b3ea3538ae3_33.action = .yes :=
  documented_iff check_0b3ea3538ae3_33 e
example : tests check_0b3ea3538ae3_33 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文节选
第二十八条（节选）　从事餐饮娱乐服务的水上设施，应当依照国家和省的有关航道、港口岸线管理规定，申请办理岸线使用审批手续。
转引依据与办理记录
-/
def check_034771c40f9d_28 : Rule :=
  ⟨"从事餐饮娱乐服务的水上设施，应当", "国家和省的有关航道、港口岸线管理规定", "申请办理岸线使用审批手续", .direct⟩
theorem rule_034771c40f9d_28 (e : Evidence) :
    documented check_034771c40f9d_28 e = true ↔ e.sameVersion = true ∧ e.inScope check_034771c40f9d_28.matter = .yes ∧
      e.identified check_034771c40f9d_28.basis = .yes ∧ e.fits check_034771c40f9d_28.matter check_034771c40f9d_28.basis = .yes ∧
      condition check_034771c40f9d_28.mode e = true ∧ e.performed check_034771c40f9d_28.basis check_034771c40f9d_28.action = .yes :=
  documented_iff check_034771c40f9d_28 e
example : tests check_034771c40f9d_28 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《四川省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128856ee83d4e
原文节选
第五条（节选）　船舶所有人和经营人及其他从事与水路交通有关活动的单位或个人应当按照国家规定缴纳水路交通规费。
转引依据与办理记录
-/
def check_5395ba9b949f_5 : Rule :=
  ⟨"船舶所有人和经营人及其他从事与水路交通有关活动的单位或个人应当", "国家规定", "缴纳水路交通规费", .direct⟩
theorem rule_5395ba9b949f_5 (e : Evidence) :
    documented check_5395ba9b949f_5 e = true ↔ e.sameVersion = true ∧ e.inScope check_5395ba9b949f_5.matter = .yes ∧
      e.identified check_5395ba9b949f_5.basis = .yes ∧ e.fits check_5395ba9b949f_5.matter check_5395ba9b949f_5.basis = .yes ∧
      condition check_5395ba9b949f_5.mode e = true ∧ e.performed check_5395ba9b949f_5.basis check_5395ba9b949f_5.action = .yes :=
  documented_iff check_5395ba9b949f_5 e
example : tests check_5395ba9b949f_5 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《四川省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019039837eba4f9d
原文节选
第八条（节选）　精神障碍患者的监护人依照民法典有关规定确定。
转引依据与办理记录
-/
def check_04f118b6afa8_8 : Rule :=
  ⟨"精神障碍患者的监护人", "民法典有关规定", "确定", .direct⟩
theorem rule_04f118b6afa8_8 (e : Evidence) :
    documented check_04f118b6afa8_8 e = true ↔ e.sameVersion = true ∧ e.inScope check_04f118b6afa8_8.matter = .yes ∧
      e.identified check_04f118b6afa8_8.basis = .yes ∧ e.fits check_04f118b6afa8_8.matter check_04f118b6afa8_8.basis = .yes ∧
      condition check_04f118b6afa8_8.mode e = true ∧ e.performed check_04f118b6afa8_8.basis check_04f118b6afa8_8.action = .yes :=
  documented_iff check_04f118b6afa8_8 e
example : tests check_04f118b6afa8_8 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《四川省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019039837eba4f9d
原文节选
第二十一条（节选）　精神障碍患者的出院依照《中华人民共和国精神卫生法》有关规定办理。
转引依据与办理记录
-/
def check_04f118b6afa8_21 : Rule :=
  ⟨"精神障碍患者的出院", "《中华人民共和国精神卫生法》有关规定", "办理", .direct⟩
theorem rule_04f118b6afa8_21 (e : Evidence) :
    documented check_04f118b6afa8_21 e = true ↔ e.sameVersion = true ∧ e.inScope check_04f118b6afa8_21.matter = .yes ∧
      e.identified check_04f118b6afa8_21.basis = .yes ∧ e.fits check_04f118b6afa8_21.matter check_04f118b6afa8_21.basis = .yes ∧
      condition check_04f118b6afa8_21.mode e = true ∧ e.performed check_04f118b6afa8_21.basis check_04f118b6afa8_21.action = .yes :=
  documented_iff check_04f118b6afa8_21 e
example : tests check_04f118b6afa8_21 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
