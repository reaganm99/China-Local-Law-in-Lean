import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《张家口市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8b993530e7
原文节选
第九条（节选）　广播、影视、网络、报刊等新闻媒体以及公共宣传栏应当积极开展吸烟和被动吸烟有害健康的宣传教育活动，
办理程度核对
-/
def check_f76cb9b8cb10_9 : Rule := ⟨"广播、影视、网络、报刊等新闻媒体以及公共宣传栏", .quality, "积极", "开展吸烟和被动吸烟有害健康的宣传教育活动"⟩
theorem rule_f76cb9b8cb10_9 (e : Evidence) :
    review check_f76cb9b8cb10_9 e = .met ↔ fulfilled check_f76cb9b8cb10_9 e :=
  met_iff check_f76cb9b8cb10_9 e
example : tests check_f76cb9b8cb10_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《张家口市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc2466ea50b6f
原文节选
第十五条（节选）　新建、扩建、改建生产建设项目取用地下水的，应当依照规定开展水资源论证和节水评价工作，
行动与明示依据核对
-/
def check_cbef9b900c60_15 : Rule := ⟨"新建、扩建、改建生产建设项目取用地下水的，", .reference, "依照规定", "开展水资源论证和节水评价工作"⟩
theorem rule_cbef9b900c60_15 (e : Evidence) :
    review check_cbef9b900c60_15 e = .met ↔ fulfilled check_cbef9b900c60_15 e :=
  met_iff check_cbef9b900c60_15 e
example : tests check_cbef9b900c60_15 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《张家口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ceefa0ad7ad0
原文节选
第三十八条（节选）　环境卫生作业应当合理安排作业时间，
办理程度核对
-/
def check_7241e41a0088_38 : Rule := ⟨"环境卫生作业", .quality, "合理", "安排作业时间"⟩
theorem rule_7241e41a0088_38 (e : Evidence) :
    review check_7241e41a0088_38 e = .met ↔ fulfilled check_7241e41a0088_38 e :=
  met_iff check_7241e41a0088_38 e
example : tests check_7241e41a0088_38 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《张家口市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049a998d60d4
原文节选
第十五条（节选）　经营性商户从业人员应当按要求参加安全培训。
行动与明示依据核对
-/
def check_6bddf5aebdfd_15 : Rule := ⟨"经营性商户从业人员", .reference, "按要求", "参加安全培训"⟩
theorem rule_6bddf5aebdfd_15 (e : Evidence) :
    review check_6bddf5aebdfd_15 e = .met ↔ fulfilled check_6bddf5aebdfd_15 e :=
  met_iff check_6bddf5aebdfd_15 e
example : tests check_6bddf5aebdfd_15 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《张家口市快递业条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049f1eed6128
原文节选
第二十条（节选）　快递企业应当依法建立和执行收寄验视制度。
行动合法性核对
-/
def check_8b7e3df0e11c_20 : Rule := ⟨"快递企业", .lawful, "依法", "建立和执行收寄验视制度"⟩
theorem rule_8b7e3df0e11c_20 (e : Evidence) :
    review check_8b7e3df0e11c_20 e = .met ↔ fulfilled check_8b7e3df0e11c_20 e :=
  met_iff check_8b7e3df0e11c_20 e
example : tests check_8b7e3df0e11c_20 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《张家口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185764156465d6a
原文节选
第六条（节选）　国家机关、企事业单位、人民团体、社会组织和公民应当积极参与文明行为促进工作。
办理程度核对
-/
def check_29ecb65061d1_6 : Rule := ⟨"国家机关、企事业单位、人民团体、社会组织和公民", .quality, "积极", "参与文明行为促进工作"⟩
theorem rule_29ecb65061d1_6 (e : Evidence) :
    review check_29ecb65061d1_6 e = .met ↔ fulfilled check_29ecb65061d1_6 e :=
  met_iff check_29ecb65061d1_6 e
example : tests check_29ecb65061d1_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《张家口市河道和水库管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401764b3f5d48612f
原文节选
第十四条（节选）　市、县级人民政府生态环境部门应当严格落实排污许可证制度，
办理程度核对
-/
def check_2d43a677dec4_14 : Rule := ⟨"市、县级人民政府生态环境部门", .quality, "严格", "落实排污许可证制度"⟩
theorem rule_2d43a677dec4_14 (e : Evidence) :
    review check_2d43a677dec4_14 e = .met ↔ fulfilled check_2d43a677dec4_14 e :=
  met_iff check_2d43a677dec4_14 e
example : tests check_2d43a677dec4_14 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《张家口市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afc9abe459fd
原文节选
第七条（节选）　产生生活垃圾的单位、家庭和个人应当依法履行生活垃圾源头减量和分类投放义务，
行动合法性核对
-/
def check_1f51a4a674b7_7 : Rule := ⟨"产生生活垃圾的单位、家庭和个人", .lawful, "依法", "履行生活垃圾源头减量和分类投放义务"⟩
theorem rule_1f51a4a674b7_7 (e : Evidence) :
    review check_1f51a4a674b7_7 e = .met ↔ fulfilled check_1f51a4a674b7_7 e :=
  met_iff check_1f51a4a674b7_7 e
example : tests check_1f51a4a674b7_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《张家口市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afc9abe459fd
原文节选
第九条（节选）　生活垃圾处理设施专项规划应当依法纳入国土空间规划，
行动合法性核对
-/
def check_1f51a4a674b7_9 : Rule := ⟨"生活垃圾处理设施专项规划", .lawful, "依法", "纳入国土空间规划"⟩
theorem rule_1f51a4a674b7_9 (e : Evidence) :
    review check_1f51a4a674b7_9 e = .met ↔ fulfilled check_1f51a4a674b7_9 e :=
  met_iff check_1f51a4a674b7_9 e
example : tests check_1f51a4a674b7_9 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《张家口市蔚县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761d79be679e0
原文节选
第二十七条（节选）　依托蔚县历史文化名城进行旅游等开发建设活动的，应当严格落实相关保护规划和保护措施，
办理程度核对
-/
def check_87f7cfd59687_27 : Rule := ⟨"依托蔚县历史文化名城进行旅游等开发建设活动的，", .quality, "严格", "落实相关保护规划和保护措施"⟩
theorem rule_87f7cfd59687_27 (e : Evidence) :
    review check_87f7cfd59687_27 e = .met ↔ fulfilled check_87f7cfd59687_27 e :=
  met_iff check_87f7cfd59687_27 e
example : tests check_87f7cfd59687_27 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
