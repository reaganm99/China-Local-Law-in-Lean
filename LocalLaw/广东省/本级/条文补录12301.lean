import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《广东省华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019155098e3a07e0
原文节选
第十四条（节选）　无法与捐赠的华侨团体、华侨投资企业取得联系的，受赠人应当通过前述方式进行公告。
触发事实下的义务记录
-/
def check_6653551a691d_14 : Rule :=
  ⟨"无法与捐赠的华侨团体、华侨投资企业取得联系的", "受赠人", "通过前述方式进行公告", .condition, .duty⟩
theorem rule_6653551a691d_14 (e : Evidence) :
    review check_6653551a691d_14 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_6653551a691d_14.condition = .yes ∧
      e.sameSubject check_6653551a691d_14.subject = .yes ∧ stageFact check_6653551a691d_14 e = .yes ∧
      e.occurrence check_6653551a691d_14.action = .yes :=
  positive_iff check_6653551a691d_14 e
example : tests check_6653551a691d_14 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第六十三条（节选）　纳入保护名录的历史建筑的所有权人、使用权人和管理人不具备维护、修缮能力的，城市、县人民政府应当给予资助。
触发事实下的义务记录
-/
def check_af315c3996bd_63 : Rule :=
  ⟨"纳入保护名录的历史建筑的所有权人、使用权人和管理人不具备维护、修缮能力的", "城市、县人民政府", "给予资助", .condition, .duty⟩
theorem rule_af315c3996bd_63 (e : Evidence) :
    review check_af315c3996bd_63 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_af315c3996bd_63.condition = .yes ∧
      e.sameSubject check_af315c3996bd_63.subject = .yes ∧ stageFact check_af315c3996bd_63 e = .yes ∧
      e.occurrence check_af315c3996bd_63.action = .yes :=
  positive_iff check_af315c3996bd_63 e
example : tests check_af315c3996bd_63 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《广东省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e47fe1722c
原文节选
第四十九条（节选）　在夫妻分居、离婚冷静期、离婚诉讼期间以及婚姻关系被依法解除后，任何人不得通过恐吓、跟踪、骚扰、谩骂、诽谤、散布隐私、限制人身自由等方式，干扰女方及其共同生活的家庭成员的正常生活。
后续时点下的禁令记录
-/
def check_085a7ebd5578_49 : Rule :=
  ⟨"在夫妻分居、离婚冷静期、离婚诉讼期间以及婚姻关系被依法解除后", "任何人", "通过恐吓、跟踪、骚扰、谩骂、诽谤、散布隐私、限制人身自由等方式，干扰女方及其共同生活的家庭成员的正常生活", .after, .ban⟩
theorem rule_085a7ebd5578_49 (e : Evidence) :
    review check_085a7ebd5578_49 e = .prohibitedAct ↔ e.scope = .yes ∧ e.facts check_085a7ebd5578_49.condition = .yes ∧
      e.sameSubject check_085a7ebd5578_49.subject = .yes ∧ stageFact check_085a7ebd5578_49 e = .yes ∧
      e.occurrence check_085a7ebd5578_49.action = .yes :=
  positive_iff check_085a7ebd5578_49 e
example : tests check_085a7ebd5578_49 =
    [.prohibitedAct, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSeen, .pending, .pending, .otherStage, .otherStage, .prohibitedAct] := by rfl

/- 《广东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac2954b3fcd
原文节选
第四十一条（节选）　未成年人住所地的居民委员会、村民委员会、妇女联合会，未成年人的父母或者其他监护人所在单位，以及中小学校、幼儿园等密切接触未成年人的单位，发现父母或者其他监护人拒绝、怠于履行家庭教育责任，或者非法阻碍其他监护人实施家庭教育的，应当予以批评教育、劝诫制止，必要时督促其接受家庭教育指导。
触发事实下的义务记录
-/
def check_b7f049e921a7_41 : Rule :=
  ⟨"未成年人住所地的居民委员会、村民委员会、妇女联合会，未成年人的父母或者其他监护人所在单位，以及中小学校、幼儿园等密切接触未成年人的单位，发现父母或者其他监护人拒绝、怠于履行家庭教育责任，或者非法阻碍其他监护人实施家庭教育的", "", "予以批评教育、劝诫制止，必要时督促其接受家庭教育指导", .condition, .duty⟩
theorem rule_b7f049e921a7_41 (e : Evidence) :
    review check_b7f049e921a7_41 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_b7f049e921a7_41.condition = .yes ∧
      e.sameSubject check_b7f049e921a7_41.subject = .yes ∧ stageFact check_b7f049e921a7_41 e = .yes ∧
      e.occurrence check_b7f049e921a7_41.action = .yes :=
  positive_iff check_b7f049e921a7_41 e
example : tests check_b7f049e921a7_41 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《广东省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bc8180a9b
原文节选
第三十八条（节选）　法定公积金转为企业资本时，所留存的该项公积金不得少于注册资本的百分之二十五。
办理场合下的禁令记录
-/
def check_6cddcc966663_38 : Rule :=
  ⟨"法定公积金转为企业资本时", "所留存的该项公积金", "少于注册资本的百分之二十五", .during, .ban⟩
theorem rule_6cddcc966663_38 (e : Evidence) :
    review check_6cddcc966663_38 e = .prohibitedAct ↔ e.scope = .yes ∧ e.facts check_6cddcc966663_38.condition = .yes ∧
      e.sameSubject check_6cddcc966663_38.subject = .yes ∧ stageFact check_6cddcc966663_38 e = .yes ∧
      e.occurrence check_6cddcc966663_38.action = .yes :=
  positive_iff check_6cddcc966663_38 e
example : tests check_6cddcc966663_38 =
    [.prohibitedAct, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSeen, .pending, .pending, .otherStage, .prohibitedAct, .otherStage] := by rfl

/- 《广东省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bc8180a9b
原文节选
第四十七条（节选）　股份合作企业因第四十六条第（一）、（二）、（四）项解散的，应当依法成立清算组，进行资产清算。
触发事实下的义务记录
-/
def check_6cddcc966663_47 : Rule :=
  ⟨"股份合作企业因第四十六条第（一）、（二）、（四）项解散的", "", "依法成立清算组，进行资产清算", .condition, .duty⟩
theorem rule_6cddcc966663_47 (e : Evidence) :
    review check_6cddcc966663_47 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_6cddcc966663_47.condition = .yes ∧
      e.sameSubject check_6cddcc966663_47.subject = .yes ∧ stageFact check_6cddcc966663_47 e = .yes ∧
      e.occurrence check_6cddcc966663_47.action = .yes :=
  positive_iff check_6cddcc966663_47 e
example : tests check_6cddcc966663_47 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《广东省高等学校学生实习与毕业生就业见习条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec49f16762298
原文节选
第二十三条（节选）　实习单位接收学生顶岗实习的，当期接收实习学生的人数不得超过本单位在职职工总人数的百分之三十。
触发事实下的禁令记录
-/
def check_ba9d2c273243_23 : Rule :=
  ⟨"实习单位接收学生顶岗实习的", "当期接收实习学生的人数", "超过本单位在职职工总人数的百分之三十", .condition, .ban⟩
theorem rule_ba9d2c273243_23 (e : Evidence) :
    review check_ba9d2c273243_23 e = .prohibitedAct ↔ e.scope = .yes ∧ e.facts check_ba9d2c273243_23.condition = .yes ∧
      e.sameSubject check_ba9d2c273243_23.subject = .yes ∧ stageFact check_ba9d2c273243_23 e = .yes ∧
      e.occurrence check_ba9d2c273243_23.action = .yes :=
  positive_iff check_ba9d2c273243_23 e
example : tests check_ba9d2c273243_23 =
    [.prohibitedAct, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSeen, .pending, .prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct] := by rfl

end LocalLaw.Supplement
