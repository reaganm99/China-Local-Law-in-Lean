import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文节选
第二十六条（节选）　向市人民代表大会提出地方性法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_e7f25b64f67b_26 : Rule := ⟨"向市人民代表大会提出地方性法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_e7f25b64f67b_26 (e : Evidence) :
    review check_e7f25b64f67b_26 e = .met ↔ fulfilled check_e7f25b64f67b_26 e :=
  met_iff check_e7f25b64f67b_26 e
example : tests check_e7f25b64f67b_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文节选
第三十八条（节选）　向市人民代表大会常务委员会提出地方性法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_e7f25b64f67b_38 : Rule := ⟨"向市人民代表大会常务委员会提出地方性法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_e7f25b64f67b_38 (e : Evidence) :
    review check_e7f25b64f67b_38 e = .met ↔ fulfilled check_e7f25b64f67b_38 e :=
  met_iff check_e7f25b64f67b_38 e
example : tests check_e7f25b64f67b_38 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河源市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cdc1eb84d5d
原文节选
第十七条（节选）　采集地自然资源主管部门获悉采集活动信息后应当予以支持，组织人员到现场巡查，并在采集活动结束后做好记录。
并列行为核对
-/
def check_ba3344b437b2_17 : Rule := ⟨"采集地自然资源主管部门获悉采集活动信息后", "予以支持，组织人员到现场巡查", .none, "在采集活动结束后做好记录"⟩
theorem rule_ba3344b437b2_17 (e : Evidence) :
    review check_ba3344b437b2_17 e = .met ↔ fulfilled check_ba3344b437b2_17 e :=
  met_iff check_ba3344b437b2_17 e
example : tests check_ba3344b437b2_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河源市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2105ef73535bd
原文节选
第二十六条（节选）　市、县（区）人民政府及其有关部门应当按照重点治理清单内容，建立健全治理协作和联动机制，开展不文明行为治理监管、联合检查、联合执法等工作，并向社会公开检查和治理情况。
并列公开核对
-/
def check_d4e6b0b673cf_26 : Rule := ⟨"市、县（区）人民政府及其有关部门", "按照重点治理清单内容，建立健全治理协作和联动机制，开展不文明行为治理监管、联合检查、联合执法等工作", .audience "向社会", "公开检查和治理情况"⟩
theorem rule_d4e6b0b673cf_26 (e : Evidence) :
    review check_d4e6b0b673cf_26 e = .met ↔ fulfilled check_d4e6b0b673cf_26 e :=
  met_iff check_d4e6b0b673cf_26 e
example : tests check_d4e6b0b673cf_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《河源市电网建设和供电服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21057543005e7
原文节选
第十条（节选）　供电企业应当落实电网改造资金并做好农村电网改造升级项目建设，
并列行为核对
-/
def check_b7c49c099cb0_10 : Rule := ⟨"供电企业", "落实电网改造资金", .none, "做好农村电网改造升级项目建设"⟩
theorem rule_b7c49c099cb0_10 (e : Evidence) :
    review check_b7c49c099cb0_10 e = .met ↔ fulfilled check_b7c49c099cb0_10 e :=
  met_iff check_b7c49c099cb0_10 e
example : tests check_b7c49c099cb0_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
