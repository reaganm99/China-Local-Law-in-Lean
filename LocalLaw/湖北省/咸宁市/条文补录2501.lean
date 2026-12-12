import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《咸宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081
原文节选
第十七条（节选）　有关专门委员会、常务委员会工作机构以及有关方面应当提前参与法规草案起草工作，
行动时效性核对
-/
def check_e2c60e2ae236_17 : Rule := ⟨"有关专门委员会、常务委员会工作机构以及有关方面", .timing, "提前", "参与法规草案起草工作"⟩
theorem rule_e2c60e2ae236_17 (e : Evidence) :
    review check_e2c60e2ae236_17 e = .met ↔ fulfilled check_e2c60e2ae236_17 e :=
  met_iff check_e2c60e2ae236_17 e
example : tests check_e2c60e2ae236_17 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《咸宁市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04745dd4931ea
原文节选
第二十二条（节选）　县（市、区）环境卫生主管部门、乡（镇）人民政府、街道办事处、村（居）民委员会应当按照县（市、区）人民政府的要求做好农村生活垃圾的分类收集、运输、处置工作。
行动与明示依据核对
-/
def check_1e8ce9ade0f5_22 : Rule := ⟨"县（市、区）环境卫生主管部门、乡（镇）人民政府、街道办事处、村（居）民委员会", .reference, "按照县（市、区）人民政府的要求", "做好农村生活垃圾的分类收集、运输、处置工作"⟩
theorem rule_1e8ce9ade0f5_22 (e : Evidence) :
    review check_1e8ce9ade0f5_22 e = .met ↔ fulfilled check_1e8ce9ade0f5_22 e :=
  met_iff check_1e8ce9ade0f5_22 e
example : tests check_1e8ce9ade0f5_22 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《咸宁市地热资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281788ff5819
原文节选
第二十一条（节选）　开发利用地热资源应当依法缴纳有关税费。
行动合法性核对
-/
def check_78057e6cea68_21 : Rule := ⟨"开发利用地热资源", .lawful, "依法", "缴纳有关税费"⟩
theorem rule_78057e6cea68_21 (e : Evidence) :
    review check_78057e6cea68_21 e = .met ↔ fulfilled check_78057e6cea68_21 e :=
  met_iff check_78057e6cea68_21 e
example : tests check_78057e6cea68_21 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《咸宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f9f8d449e5
原文节选
第六条（节选）　文明行为促进工作是全社会的共同责任，单位和个人应当积极支持和参与文明行为促进工作。
办理程度核对
-/
def check_fadb820f5d6d_6 : Rule := ⟨"文明行为促进工作是全社会的共同责任，单位和个人", .quality, "积极", "支持和参与文明行为促进工作"⟩
theorem rule_fadb820f5d6d_6 (e : Evidence) :
    review check_fadb820f5d6d_6 e = .met ↔ fulfilled check_fadb820f5d6d_6 e :=
  met_iff check_fadb820f5d6d_6 e
example : tests check_fadb820f5d6d_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《咸宁市淦河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047457b240167
原文节选
第十六条（节选）　淦河流域各类船舶应当按照规定配备和使用污染物、废弃物收集设施，
行动与明示依据核对
-/
def check_a89886fb643f_16 : Rule := ⟨"淦河流域各类船舶", .reference, "按照规定", "配备和使用污染物、废弃物收集设施"⟩
theorem rule_a89886fb643f_16 (e : Evidence) :
    review check_a89886fb643f_16 e = .met ↔ fulfilled check_a89886fb643f_16 e :=
  met_iff check_a89886fb643f_16 e
example : tests check_a89886fb643f_16 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《咸宁市西凉湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae41deb62444
原文节选
第十条（节选）　市、流域县（市、区）人民政府及其有关主管部门组织编制涉及西凉湖保护的相关规划，应当严格落实耕地和永久基本农田保护红线、生态保护红线、城镇开发边界等管控要求，
办理程度核对
-/
def check_d9d13e4a2565_10 : Rule := ⟨"市、流域县（市、区）人民政府及其有关主管部门组织编制涉及西凉湖保护的相关规划，", .quality, "严格", "落实耕地和永久基本农田保护红线、生态保护红线、城镇开发边界等管控要求"⟩
theorem rule_d9d13e4a2565_10 (e : Evidence) :
    review check_d9d13e4a2565_10 e = .met ↔ fulfilled check_d9d13e4a2565_10 e :=
  met_iff check_d9d13e4a2565_10 e
example : tests check_d9d13e4a2565_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《咸宁市陆水流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01798da31ceb0036
原文节选
第十六条（节选）　陆水流域水电站、水库等水利工程经营管理单位应当严格执行流域水量调度方案，
办理程度核对
-/
def check_4f9ed77475b2_16 : Rule := ⟨"陆水流域水电站、水库等水利工程经营管理单位", .quality, "严格", "执行流域水量调度方案"⟩
theorem rule_4f9ed77475b2_16 (e : Evidence) :
    review check_4f9ed77475b2_16 e = .met ↔ fulfilled check_4f9ed77475b2_16 e :=
  met_iff check_4f9ed77475b2_16 e
example : tests check_4f9ed77475b2_16 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
