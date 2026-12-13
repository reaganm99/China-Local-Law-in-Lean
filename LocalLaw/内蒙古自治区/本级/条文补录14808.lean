import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《内蒙古自治区农村牧区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e73276265c
原文节选
第四十条（节选）　财政专项扶贫资金应当按照国库支付和政府采购制度的规定支付。
转引依据与办理记录
-/
def check_c79355125bd7_40 : Rule :=
  ⟨"财政专项扶贫资金应当", "国库支付和政府采购制度的规定", "支付", .direct⟩
theorem rule_c79355125bd7_40 (e : Evidence) :
    documented check_c79355125bd7_40 e = true ↔ e.sameVersion = true ∧ e.inScope check_c79355125bd7_40.matter = .yes ∧
      e.identified check_c79355125bd7_40.basis = .yes ∧ e.fits check_c79355125bd7_40.matter check_c79355125bd7_40.basis = .yes ∧
      condition check_c79355125bd7_40.mode e = true ∧ e.performed check_c79355125bd7_40.basis check_c79355125bd7_40.action = .yes :=
  documented_iff check_c79355125bd7_40 e
example : tests check_c79355125bd7_40 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《内蒙古自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534ae45647f3a
原文节选
第十条（节选）　旗县级以上人民政府或者有关部门对在志愿服务事业发展中做出突出贡献的志愿者、志愿服务组织，按照法律、法规和国家、自治区有关规定予以表彰、奖励。
转引依据与办理记录
-/
def check_14c79919037a_10 : Rule :=
  ⟨"旗县级以上人民政府或者有关部门对在志愿服务事业发展中做出突出贡献的志愿者、志愿服务组织，", "法律、法规和国家、自治区有关规定", "予以表彰、奖励", .direct⟩
theorem rule_14c79919037a_10 (e : Evidence) :
    documented check_14c79919037a_10 e = true ↔ e.sameVersion = true ∧ e.inScope check_14c79919037a_10.matter = .yes ∧
      e.identified check_14c79919037a_10.basis = .yes ∧ e.fits check_14c79919037a_10.matter check_14c79919037a_10.basis = .yes ∧
      condition check_14c79919037a_10.mode e = true ∧ e.performed check_14c79919037a_10.basis check_14c79919037a_10.action = .yes :=
  documented_iff check_14c79919037a_10 e
example : tests check_14c79919037a_10 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《内蒙古自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534ae45647f3a
原文节选
第二十三条（节选）　在志愿服务组织中，根据中国共产党章程的规定，设立中国共产党的组织，开展党的活动，引导共产党员、共青团员带头参与志愿服务活动。
转引依据与办理记录
-/
def check_14c79919037a_23 : Rule :=
  ⟨"在志愿服务组织中，", "中国共产党章程的规定", "设立中国共产党的组织，开展党的活动，引导共产党员、共青团员带头参与志愿服务活动", .direct⟩
theorem rule_14c79919037a_23 (e : Evidence) :
    documented check_14c79919037a_23 e = true ↔ e.sameVersion = true ∧ e.inScope check_14c79919037a_23.matter = .yes ∧
      e.identified check_14c79919037a_23.basis = .yes ∧ e.fits check_14c79919037a_23.matter check_14c79919037a_23.basis = .yes ∧
      condition check_14c79919037a_23.mode e = true ∧ e.performed check_14c79919037a_23.basis check_14c79919037a_23.action = .yes :=
  documented_iff check_14c79919037a_23 e
example : tests check_14c79919037a_23 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《内蒙古自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62c7c4660b65
原文节选
第二十九条（节选）　对外提供未公开的测绘成果，必须经自治区人民政府测绘行政主管部门审核，并按照国家有关规定办理审批手续。
转引依据与办理记录
-/
def check_4b2772e0d3f8_29 : Rule :=
  ⟨"对外提供未公开的测绘成果，必须经自治区人民政府测绘行政主管部门审核，并", "国家有关规定", "办理审批手续", .direct⟩
theorem rule_4b2772e0d3f8_29 (e : Evidence) :
    documented check_4b2772e0d3f8_29 e = true ↔ e.sameVersion = true ∧ e.inScope check_4b2772e0d3f8_29.matter = .yes ∧
      e.identified check_4b2772e0d3f8_29.basis = .yes ∧ e.fits check_4b2772e0d3f8_29.matter check_4b2772e0d3f8_29.basis = .yes ∧
      condition check_4b2772e0d3f8_29.mode e = true ∧ e.performed check_4b2772e0d3f8_29.basis check_4b2772e0d3f8_29.action = .yes :=
  documented_iff check_4b2772e0d3f8_29 e
example : tests check_4b2772e0d3f8_29 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
