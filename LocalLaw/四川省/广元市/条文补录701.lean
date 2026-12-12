import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《广元市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6675b93f94
原文节选
第十三条（节选）　任何单位和个人不得擅自在城市道路、广场等公共场所以及房屋屋顶、平台等区域建设建（构）筑物或者其他设施。
普遍禁止
-/
def check_76ff025e8a28_13 : Rule := ⟨.publicActors, "任何单位和个人", "擅自在城市道路、广场等公共场所以及房屋屋顶、平台等区域建设建（构）筑物或者其他设施", true⟩
theorem rule_76ff025e8a28_13 (xs : List Entry) :
    review check_76ff025e8a28_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_76ff025e8a28_13 x :=
  witness _ _
example : tests check_76ff025e8a28_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广元市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6675b93f94
原文节选
第二十七条（节选）　乡（镇）人民政府和街道办事处应当在适当地点设置公共张贴栏，并负责日常管理。
乡镇和街道职责
-/
def check_76ff025e8a28_27 : Rule := ⟨.townAndStreet, "乡（镇）人民政府和街道办事处", "在适当地点设置公共张贴栏，并负责日常管理", false⟩
theorem rule_76ff025e8a28_27 (xs : List Entry) :
    review check_76ff025e8a28_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_76ff025e8a28_27 x :=
  witness _ _
example : tests check_76ff025e8a28_27 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广元市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427205ce606f
原文节选
第五条（节选）　村（居）民委员会应当加强文明行为的宣传、教育和引导，协助做好村（社区）文明行为促进工作。
村居委员会职责
-/
def check_b4f5e94db980_5 : Rule := ⟨.committees, "村（居）民委员会", "加强文明行为的宣传、教育和引导，协助做好村（社区）文明行为促进工作", false⟩
theorem rule_b4f5e94db980_5 (xs : List Entry) :
    review check_b4f5e94db980_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b4f5e94db980_5 x :=
  witness _ _
example : tests check_b4f5e94db980_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广元市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba77c766f0b1f
原文节选
第二十一条（节选）　任何单位和个人不得损坏或者擅自移动海绵城市设施的警示标识。
普遍禁止
-/
def check_f0810309e45a_21 : Rule := ⟨.publicActors, "任何单位和个人", "损坏或者擅自移动海绵城市设施的警示标识", true⟩
theorem rule_f0810309e45a_21 (xs : List Entry) :
    review check_f0810309e45a_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f0810309e45a_21 x :=
  witness _ _
example : tests check_f0810309e45a_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
