import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《资阳市中心城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d4b1a3875
原文节选
第三十五条（节选）　建筑工地、闲置土地、待建用地的建设单位、土地使用权人应当规范设置围墙、围挡，并在围墙、围挡上按要求设置宣传社会主义核心价值观、地方人文特色等公益广告。
并列行为核对
-/
def check_c5a06f06bd49_35 : Rule := ⟨"建筑工地、闲置土地、待建用地的建设单位、土地使用权人", "规范设置围墙、围挡", .none, "在围墙、围挡上按要求设置宣传社会主义核心价值观、地方人文特色等公益广告"⟩
theorem rule_c5a06f06bd49_35 (e : Evidence) :
    review check_c5a06f06bd49_35 e = .met ↔ fulfilled check_c5a06f06bd49_35 e :=
  met_iff check_c5a06f06bd49_35 e
example : tests check_c5a06f06bd49_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第三十四条（节选）　提出地方性法规案，应当同时提出地方性法规草案文本及其说明，并提供相关的论证、听证、评估报告、条文依据等必要的参阅资料。
并列行为核对
-/
def check_463c8cd5aa99_34 : Rule := ⟨"提出地方性法规案，", "同时提出地方性法规草案文本及其说明", .none, "提供相关的论证、听证、评估报告、条文依据等必要的参阅资料"⟩
theorem rule_463c8cd5aa99_34 (e : Evidence) :
    review check_463c8cd5aa99_34 e = .met ↔ fulfilled check_463c8cd5aa99_34 e :=
  met_iff check_463c8cd5aa99_34 e
example : tests check_463c8cd5aa99_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《资阳市城区建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d269c7958
原文节选
第六条（节选）　产生建筑垃圾的单位和个人，应当承担处置建筑垃圾的责任，并按照有关规定交纳处置费用。
并列行为核对
-/
def check_5652cb56fbaf_6 : Rule := ⟨"产生建筑垃圾的单位和个人，", "承担处置建筑垃圾的责任", .none, "按照有关规定交纳处置费用"⟩
theorem rule_5652cb56fbaf_6 (e : Evidence) :
    review check_5652cb56fbaf_6 e = .met ↔ fulfilled check_5652cb56fbaf_6 e :=
  met_iff check_5652cb56fbaf_6 e
example : tests check_5652cb56fbaf_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
