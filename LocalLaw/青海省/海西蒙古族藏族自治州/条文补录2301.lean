import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b38cd61fcf
原文节选
第九条（节选）　立法项目的评审、论证、咨询、评估等所需专项经费，应当列入本级财政预算并予以保障。
并列行为核对
-/
def check_8d757626c2e2_9 : Rule := ⟨"立法项目的评审、论证、咨询、评估等所需专项经费，", "列入本级财政预算", .none, "予以保障"⟩
theorem rule_8d757626c2e2_9 (e : Evidence) :
    review check_8d757626c2e2_9 e = .met ↔ fulfilled check_8d757626c2e2_9 e :=
  met_iff check_8d757626c2e2_9 e
example : tests check_8d757626c2e2_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b38cd61fcf
原文节选
第十四条（节选）　列入立法计划的立法项目，提案人和有关单位应当做好法规、条例草案起草工作，并在年内提请常务委员会会议审议。
并列行为核对
-/
def check_8d757626c2e2_14 : Rule := ⟨"列入立法计划的立法项目，提案人和有关单位", "做好法规、条例草案起草工作", .none, "在年内提请常务委员会会议审议"⟩
theorem rule_8d757626c2e2_14 (e : Evidence) :
    review check_8d757626c2e2_14 e = .met ↔ fulfilled check_8d757626c2e2_14 e :=
  met_iff check_8d757626c2e2_14 e
example : tests check_8d757626c2e2_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《海西蒙古族藏族自治州水资源管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b97a1bd9a27d7
原文节选
第二十五条（节选）　州、市（县）人民政府、行委自然资源和生态环境部门应当会同其他相关部门，加强对地下水水质、水量的监测，建立技术档案，并定期向同级人民政府报告监测情况。
并列时效核对
-/
def check_0c97cf09bbbb_25 : Rule := ⟨"州、市（县）人民政府、行委自然资源和生态环境部门", "会同其他相关部门，加强对地下水水质、水量的监测，建立技术档案", .timing "定期", "向同级人民政府报告监测情况"⟩
theorem rule_0c97cf09bbbb_25 (e : Evidence) :
    review check_0c97cf09bbbb_25 e = .met ↔ fulfilled check_0c97cf09bbbb_25 e :=
  met_iff check_0c97cf09bbbb_25 e
example : tests check_0c97cf09bbbb_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
