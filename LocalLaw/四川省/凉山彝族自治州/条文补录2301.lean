import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《凉山彝族自治州民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017567c91f2f32ec
原文节选
第二十二条（节选）　自治州、县（市）人民政府教育行政部门，应当将民族团结进步教育作为学校德育教育的重要内容，纳入各级各类学校课程计划，并加强对各级各类学校开展民族团结进步教育工作的指导和考核，
并列行为核对
-/
def check_663943060dda_22 : Rule := ⟨"自治州、县（市）人民政府教育行政部门，", "将民族团结进步教育作为学校德育教育的重要内容，纳入各级各类学校课程计划", .none, "加强对各级各类学校开展民族团结进步教育工作的指导和考核"⟩
theorem rule_663943060dda_22 (e : Evidence) :
    review check_663943060dda_22 e = .met ↔ fulfilled check_663943060dda_22 e :=
  met_iff check_663943060dda_22 e
example : tests check_663943060dda_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《凉山彝族自治州立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b05786dfa
原文节选
第十六条（节选）　提出法规案，应当同时提出草案文本及起草说明，并提供相关的参阅资料；
并列行为核对
-/
def check_c870e5fa9ef4_16 : Rule := ⟨"提出法规案，", "同时提出草案文本及起草说明", .none, "提供相关的参阅资料"⟩
theorem rule_c870e5fa9ef4_16 (e : Evidence) :
    review check_c870e5fa9ef4_16 e = .met ↔ fulfilled check_c870e5fa9ef4_16 e :=
  met_iff check_c870e5fa9ef4_16 e
example : tests check_c870e5fa9ef4_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《凉山彝族自治州立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b05786dfa
原文节选
第二十一条（节选）　列入代表大会会议议程的法规案在交付表决前，提案人要求撤回的，应当说明理由，经代表大会主席团同意，并向代表大会报告，
并列行为核对
-/
def check_c870e5fa9ef4_21 : Rule := ⟨"列入代表大会会议议程的法规案在交付表决前，提案人要求撤回的，", "说明理由，经代表大会主席团同意", .none, "向代表大会报告"⟩
theorem rule_c870e5fa9ef4_21 (e : Evidence) :
    review check_c870e5fa9ef4_21 e = .met ↔ fulfilled check_c870e5fa9ef4_21 e :=
  met_iff check_c870e5fa9ef4_21 e
example : tests check_c870e5fa9ef4_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
