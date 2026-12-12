import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《濮阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f9c6f33290
原文节选
第十五条（节选）　农村中小学校调整后的富余资产和用地应当优先设立幼儿园。
行动优先性核对
-/
def check_27540e950a77_15 : Rule := ⟨"农村中小学校调整后的富余资产和用地", .priority, "优先", "设立幼儿园"⟩
theorem rule_27540e950a77_15 (e : Evidence) :
    review check_27540e950a77_15 e = .met ↔ fulfilled check_27540e950a77_15 e :=
  met_iff check_27540e950a77_15 e
example : tests check_27540e950a77_15 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《濮阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f9c6f33290
原文节选
第二十条（节选）　中小学校、幼儿园在设计和建设中应当充分考虑中小学生和学龄前儿童使用特点，
办理程度核对
-/
def check_27540e950a77_20 : Rule := ⟨"中小学校、幼儿园在设计和建设中", .quality, "充分", "考虑中小学生和学龄前儿童使用特点"⟩
theorem rule_27540e950a77_20 (e : Evidence) :
    review check_27540e950a77_20 e = .met ↔ fulfilled check_27540e950a77_20 e :=
  met_iff check_27540e950a77_20 e
example : tests check_27540e950a77_20 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《濮阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35e2da65b2
原文节选
第十八条（节选）　农村生活垃圾应当逐步实行分类处理，
办理程度核对
-/
def check_409e03e541f8_18 : Rule := ⟨"农村生活垃圾", .quality, "逐步", "实行分类处理"⟩
theorem rule_409e03e541f8_18 (e : Evidence) :
    review check_409e03e541f8_18 e = .met ↔ fulfilled check_409e03e541f8_18 e :=
  met_iff check_409e03e541f8_18 e
example : tests check_409e03e541f8_18 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《濮阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e34b0b9658b
原文节选
第九条（节选）　市、卫河流域县人民政府及其有关部门在编制涉及卫河流域的相关规划时，应当严格落实国家、流域、省有关规划和管控要求，
办理程度核对
-/
def check_ade3587b5d82_9 : Rule := ⟨"市、卫河流域县人民政府及其有关部门在编制涉及卫河流域的相关规划时，", .quality, "严格", "落实国家、流域、省有关规划和管控要求"⟩
theorem rule_ade3587b5d82_9 (e : Evidence) :
    review check_ade3587b5d82_9 e = .met ↔ fulfilled check_ade3587b5d82_9 e :=
  met_iff check_ade3587b5d82_9 e
example : tests check_ade3587b5d82_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《濮阳市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3576e2714d
原文节选
第十条（节选）　新建居民住宅应当按照一户一表、水表出户、计量到户的要求进行设计和建设，
行动与明示依据核对
-/
def check_076c07539ec0_10 : Rule := ⟨"新建居民住宅", .reference, "按照一户一表、水表出户、计量到户的要求", "进行设计和建设"⟩
theorem rule_076c07539ec0_10 (e : Evidence) :
    review check_076c07539ec0_10 e = .met ↔ fulfilled check_076c07539ec0_10 e :=
  met_iff check_076c07539ec0_10 e
example : tests check_076c07539ec0_10 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《濮阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e32a10b6541
原文节选
第二十二条（节选）　市、县（区）人民政府应当严格控制新建、扩建石油、化工、电力、有色金属冶炼、水泥、建筑陶瓷等重点行业高排放、高污染项目。
办理程度核对
-/
def check_2a5cc839d0b2_22 : Rule := ⟨"市、县（区）人民政府", .quality, "严格", "控制新建、扩建石油、化工、电力、有色金属冶炼、水泥、建筑陶瓷等重点行业高排放、高污染项目"⟩
theorem rule_2a5cc839d0b2_22 (e : Evidence) :
    review check_2a5cc839d0b2_22 e = .met ↔ fulfilled check_2a5cc839d0b2_22 e :=
  met_iff check_2a5cc839d0b2_22 e
example : tests check_2a5cc839d0b2_22 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《濮阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e32a10b6541
原文节选
第二十六条（节选）　鼓励生产、进口、销售、使用低毒、低挥发性有机物含量的原辅材料和产品，工业涂装企业等应当按照规定使用低挥发性有机物含量的原辅材料和产品。
行动与明示依据核对
-/
def check_2a5cc839d0b2_26 : Rule := ⟨"鼓励生产、进口、销售、使用低毒、低挥发性有机物含量的原辅材料和产品，工业涂装企业等", .reference, "按照规定", "使用低挥发性有机物含量的原辅材料和产品"⟩
theorem rule_2a5cc839d0b2_26 (e : Evidence) :
    review check_2a5cc839d0b2_26 e = .met ↔ fulfilled check_2a5cc839d0b2_26 e :=
  met_iff check_2a5cc839d0b2_26 e
example : tests check_2a5cc839d0b2_26 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《濮阳市戚城遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a74c46d5f
原文节选
第十一条（节选）　在戚城遗址建设控制地带内新建、改建、扩建、重建建设工程，应当依法进行环境影响评价，
行动合法性核对
-/
def check_282153c93621_11 : Rule := ⟨"在戚城遗址建设控制地带内新建、改建、扩建、重建建设工程，", .lawful, "依法", "进行环境影响评价"⟩
theorem rule_282153c93621_11 (e : Evidence) :
    review check_282153c93621_11 e = .met ↔ fulfilled check_282153c93621_11 e :=
  met_iff check_282153c93621_11 e
example : tests check_282153c93621_11 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《濮阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e36c3ba4eca
原文节选
第七条（节选）　国家机关、企业事业单位、社会组织和公民应当积极参与文明行为促进工作。
办理程度核对
-/
def check_1c24497c05ff_7 : Rule := ⟨"国家机关、企业事业单位、社会组织和公民", .quality, "积极", "参与文明行为促进工作"⟩
theorem rule_1c24497c05ff_7 (e : Evidence) :
    review check_1c24497c05ff_7 e = .met ↔ fulfilled check_1c24497c05ff_7 e :=
  met_iff check_1c24497c05ff_7 e
example : tests check_1c24497c05ff_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《濮阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e36c3ba4eca
原文节选
第二十二条（节选）　报刊、广播、电视、网络等媒体应当积极宣传文明行为规范，
办理程度核对
-/
def check_1c24497c05ff_22 : Rule := ⟨"报刊、广播、电视、网络等媒体", .quality, "积极", "宣传文明行为规范"⟩
theorem rule_1c24497c05ff_22 (e : Evidence) :
    review check_1c24497c05ff_22 e = .met ↔ fulfilled check_1c24497c05ff_22 e :=
  met_iff check_1c24497c05ff_22 e
example : tests check_1c24497c05ff_22 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
