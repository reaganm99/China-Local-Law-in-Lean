import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《玉溪市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196576f8b936581
原文节选
第十三条（节选）　提请市人民代表大会及其常务委员会审议的地方性法规案，应当同时提出地方性法规草案文本及其说明，并提供条文注释和必要的参阅资料。
并列行为核对
-/
def check_9585e9b28bbf_13 : Rule := ⟨"提请市人民代表大会及其常务委员会审议的地方性法规案，", "同时提出地方性法规草案文本及其说明", .none, "提供条文注释和必要的参阅资料"⟩
theorem rule_9585e9b28bbf_13 (e : Evidence) :
    review check_9585e9b28bbf_13 e = .met ↔ fulfilled check_9585e9b28bbf_13 e :=
  met_iff check_9585e9b28bbf_13 e
example : tests check_9585e9b28bbf_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《玉溪市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a32f3879a321d
原文节选
第十六条（节选）　县（市、区）人民政府有关部门、乡（镇）人民政府和街道办事处应当根据区域位置、人口规模、自然环境、经济社会发展水平和生产生活习惯，科学确定农村生活污水处理模式，统筹规划建设公共部分生活污水收集、处理设施，并保障其正常运行。
并列行为核对
-/
def check_2d4b794c1475_16 : Rule := ⟨"县（市、区）人民政府有关部门、乡（镇）人民政府和街道办事处", "根据区域位置、人口规模、自然环境、经济社会发展水平和生产生活习惯，科学确定农村生活污水处理模式，统筹规划建设公共部分生活污水收集、处理设施", .none, "保障其正常运行"⟩
theorem rule_2d4b794c1475_16 (e : Evidence) :
    review check_2d4b794c1475_16 e = .met ↔ fulfilled check_2d4b794c1475_16 e :=
  met_iff check_2d4b794c1475_16 e
example : tests check_2d4b794c1475_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《玉溪市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a32f3879a321d
原文节选
第二十条（节选）　县（市、区）人民政府有关部门、乡（镇）人民政府和街道办事处应当在党群服务中心、文化活动中心、学校、集贸市场、乡村旅游景点等人口集中区域新建、改建公共卫生厕所，并建立健全日常管护机制，
并列行为核对
-/
def check_2d4b794c1475_20 : Rule := ⟨"县（市、区）人民政府有关部门、乡（镇）人民政府和街道办事处", "在党群服务中心、文化活动中心、学校、集贸市场、乡村旅游景点等人口集中区域新建、改建公共卫生厕所", .none, "建立健全日常管护机制"⟩
theorem rule_2d4b794c1475_20 (e : Evidence) :
    review check_2d4b794c1475_20 e = .met ↔ fulfilled check_2d4b794c1475_20 e :=
  met_iff check_2d4b794c1475_20 e
example : tests check_2d4b794c1475_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
