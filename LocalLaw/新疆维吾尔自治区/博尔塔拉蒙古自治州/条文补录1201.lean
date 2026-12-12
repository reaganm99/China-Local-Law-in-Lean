import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《博尔塔拉蒙古自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd405e5060806
原文节选
第二十一条（节选）　自治州、县（市）人民政府及其有关部门、精神文明建设工作机构，应当定期组织开展文明城市、文明村镇、文明单位、文明家庭、文明校园等创建活动，
周期办理
-/
def check_2c428dda46f2_21 : Rule := ⟨.period, "自治州、县（市）人民政府及其有关部门、精神文明建设工作机构，", "定期", "组织开展文明城市、文明村镇、文明单位、文明家庭、文明校园等创建活动"⟩
theorem rule_2c428dda46f2_21 (e : Evidence) :
    review check_2c428dda46f2_21 e = .complete ↔ fulfilled check_2c428dda46f2_21 e :=
  complete_iff check_2c428dda46f2_21 e
example : tests check_2c428dda46f2_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《博尔塔拉蒙古自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd405e5060806
原文节选
第二十二条（节选）　机场、车站、医院、商场、公园、政务大厅、旅游景区、文体场馆、医疗机构等公共场所应当按照有关规定配备爱心座椅、母婴室、无障碍厕所或者厕位等便民设施，
依指定依据办理
-/
def check_2c428dda46f2_22 : Rule := ⟨.basis, "机场、车站、医院、商场、公园、政务大厅、旅游景区、文体场馆、医疗机构等公共场所", "按照有关规定", "配备爱心座椅、母婴室、无障碍厕所或者厕位等便民设施"⟩
theorem rule_2c428dda46f2_22 (e : Evidence) :
    review check_2c428dda46f2_22 e = .complete ↔ fulfilled check_2c428dda46f2_22 e :=
  complete_iff check_2c428dda46f2_22 e
example : tests check_2c428dda46f2_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
