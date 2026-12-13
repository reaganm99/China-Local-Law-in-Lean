import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《江苏省企业事业单位内部治安保卫条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb329e8d52e1
原文节选
第十五条（节选）　在县级以上人民政府、有关部门发布安全预警或者发生治安突发事件等紧急情况下，以及国家和省重大活动等特殊时段，有关单位应当依照有关规定
明示依据与义务适用事项
-/
def check_dfb792b14ae0_15 : Rule :=
  ⟨"在县级以上人民政府、有关部门发布安全预警或者发生治安突发事件等紧急情况下，以及国家和省重大活动等特殊时段，有关单位", "有关规定", "应当依照", .direct⟩
theorem rule_dfb792b14ae0_15 (e : Evidence) :
    documented check_dfb792b14ae0_15 e = true ↔ e.sameVersion = true ∧ e.inScope check_dfb792b14ae0_15.matter = .yes ∧
      e.identified check_dfb792b14ae0_15.basis = .yes ∧ e.fits check_dfb792b14ae0_15.matter check_dfb792b14ae0_15.basis = .yes ∧
      condition check_dfb792b14ae0_15.mode e = true ∧ e.performed check_dfb792b14ae0_15.basis check_dfb792b14ae0_15.action = .yes :=
  documented_iff check_dfb792b14ae0_15 e
example : tests check_dfb792b14ae0_15 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《江苏省公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb597245684e
原文节选
第九条（节选）　实施安全检查应当遵守国家和省规定
明示的遵守事项与依据
-/
def check_fc8eb89f6135_9 : Rule :=
  ⟨"实施安全检查", "国家和省规定", "应当遵守", .direct⟩
theorem rule_fc8eb89f6135_9 (e : Evidence) :
    documented check_fc8eb89f6135_9 e = true ↔ e.sameVersion = true ∧ e.inScope check_fc8eb89f6135_9.matter = .yes ∧
      e.identified check_fc8eb89f6135_9.basis = .yes ∧ e.fits check_fc8eb89f6135_9.matter check_fc8eb89f6135_9.basis = .yes ∧
      condition check_fc8eb89f6135_9.mode e = true ∧ e.performed check_fc8eb89f6135_9.basis check_fc8eb89f6135_9.action = .yes :=
  documented_iff check_fc8eb89f6135_9 e
example : tests check_fc8eb89f6135_9 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《江苏省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b78215b182c
原文节选
第十三条（节选）　动物、动物产品的运载工具、垫料、包装物、容器等应当符合国务院农业农村主管部门规定
明确适用的标准或规范
-/
def check_1328765c49c7_13 : Rule :=
  ⟨"动物、动物产品的运载工具、垫料、包装物、容器等", "国务院农业农村主管部门规定", "应当符合", .direct⟩
theorem rule_1328765c49c7_13 (e : Evidence) :
    documented check_1328765c49c7_13 e = true ↔ e.sameVersion = true ∧ e.inScope check_1328765c49c7_13.matter = .yes ∧
      e.identified check_1328765c49c7_13.basis = .yes ∧ e.fits check_1328765c49c7_13.matter check_1328765c49c7_13.basis = .yes ∧
      condition check_1328765c49c7_13.mode e = true ∧ e.performed check_1328765c49c7_13.basis check_1328765c49c7_13.action = .yes :=
  documented_iff check_1328765c49c7_13 e
example : tests check_1328765c49c7_13 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《江苏省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63
原文节选
第十三条（节选）　发布前款规定以外处方药广告的，应当符合法律、行政法规的规定
明确适用的标准或规范
-/
def check_48cf6f57df5d_13 : Rule :=
  ⟨"发布前款规定以外处方药广告的，", "法律、行政法规的规定", "应当符合", .direct⟩
theorem rule_48cf6f57df5d_13 (e : Evidence) :
    documented check_48cf6f57df5d_13 e = true ↔ e.sameVersion = true ∧ e.inScope check_48cf6f57df5d_13.matter = .yes ∧
      e.identified check_48cf6f57df5d_13.basis = .yes ∧ e.fits check_48cf6f57df5d_13.matter check_48cf6f57df5d_13.basis = .yes ∧
      condition check_48cf6f57df5d_13.mode e = true ∧ e.performed check_48cf6f57df5d_13.basis check_48cf6f57df5d_13.action = .yes :=
  documented_iff check_48cf6f57df5d_13 e
example : tests check_48cf6f57df5d_13 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《江苏省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f2fcc90746
原文节选
第三十一条（节选）　从境外引进林木种子、苗木和其他繁殖材料，应当符合国家有关规定
明确适用的标准或规范
-/
def check_e69e766c658f_31 : Rule :=
  ⟨"从境外引进林木种子、苗木和其他繁殖材料，", "国家有关规定", "应当符合", .direct⟩
theorem rule_e69e766c658f_31 (e : Evidence) :
    documented check_e69e766c658f_31 e = true ↔ e.sameVersion = true ∧ e.inScope check_e69e766c658f_31.matter = .yes ∧
      e.identified check_e69e766c658f_31.basis = .yes ∧ e.fits check_e69e766c658f_31.matter check_e69e766c658f_31.basis = .yes ∧
      condition check_e69e766c658f_31.mode e = true ∧ e.performed check_e69e766c658f_31.basis check_e69e766c658f_31.action = .yes :=
  documented_iff check_e69e766c658f_31 e
example : tests check_e69e766c658f_31 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《江苏省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee3fa133023a
原文节选
第九条（节选）　苗种生产应当执行国家或者省规定
明示依据与义务适用事项
-/
def check_9467bd115ba2_9 : Rule :=
  ⟨"苗种生产", "国家或者省规定", "应当执行", .direct⟩
theorem rule_9467bd115ba2_9 (e : Evidence) :
    documented check_9467bd115ba2_9 e = true ↔ e.sameVersion = true ∧ e.inScope check_9467bd115ba2_9.matter = .yes ∧
      e.identified check_9467bd115ba2_9.basis = .yes ∧ e.fits check_9467bd115ba2_9.matter check_9467bd115ba2_9.basis = .yes ∧
      condition check_9467bd115ba2_9.mode e = true ∧ e.performed check_9467bd115ba2_9.basis check_9467bd115ba2_9.action = .yes :=
  documented_iff check_9467bd115ba2_9 e
example : tests check_9467bd115ba2_9 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《江苏省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bc55f8a164b
原文节选
第三十一条（节选）　因科研、药用、展示等特殊情况，需要对野生动物进行非食用性利用的，应当按照国家有关规定
明示依据与义务适用事项
-/
def check_cb938474e9d3_31 : Rule :=
  ⟨"因科研、药用、展示等特殊情况，需要对野生动物进行非食用性利用的，", "国家有关规定", "应当按照", .direct⟩
theorem rule_cb938474e9d3_31 (e : Evidence) :
    documented check_cb938474e9d3_31 e = true ↔ e.sameVersion = true ∧ e.inScope check_cb938474e9d3_31.matter = .yes ∧
      e.identified check_cb938474e9d3_31.basis = .yes ∧ e.fits check_cb938474e9d3_31.matter check_cb938474e9d3_31.basis = .yes ∧
      condition check_cb938474e9d3_31.mode e = true ∧ e.performed check_cb938474e9d3_31.basis check_cb938474e9d3_31.action = .yes :=
  documented_iff check_cb938474e9d3_31 e
example : tests check_cb938474e9d3_31 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《江苏省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a1df89122be
原文节选
第四十一条（节选）　铁路车站所在地设区的市、县（市、区）人民政府公安、城市管理等有关部门应当按照有关规定
明示依据与义务适用事项
-/
def check_3dd2126df802_41 : Rule :=
  ⟨"铁路车站所在地设区的市、县（市、区）人民政府公安、城市管理等有关部门", "有关规定", "应当按照", .direct⟩
theorem rule_3dd2126df802_41 (e : Evidence) :
    documented check_3dd2126df802_41 e = true ↔ e.sameVersion = true ∧ e.inScope check_3dd2126df802_41.matter = .yes ∧
      e.identified check_3dd2126df802_41.basis = .yes ∧ e.fits check_3dd2126df802_41.matter check_3dd2126df802_41.basis = .yes ∧
      condition check_3dd2126df802_41.mode e = true ∧ e.performed check_3dd2126df802_41.basis check_3dd2126df802_41.action = .yes :=
  documented_iff check_3dd2126df802_41 e
example : tests check_3dd2126df802_41 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
