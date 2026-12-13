import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《广州国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd8313ad26930
原文节选
第二十六条（节选）　在本市进行仲裁活动的当事人可以约定仲裁程序适用的仲裁规则，包括仲裁机构以及境内外仲裁机构在本市设立的分支机构、业务机构仲裁规则，香港特别行政区、澳门特别行政区或者其他国家、地区仲裁规则，以及国际通行的仲裁规则，但当事人约定适用的仲裁规则将损害仲裁地的公共利益、与仲裁地法律法规的强制性规定相抵触的情形除外。
选择分支的明文例外
-/
def check_30f6a0731878_26 : Rule :=
  ⟨"在本市进行仲裁活动的当事人可以约定仲裁程序适用的仲裁规则，包括仲裁机构以及境内外仲裁机构在本市设立的分支机构、业务机构仲裁规则，香港特别行政区、澳门特别行政区或者其他国家、地区仲裁规则，以及国际通行的仲裁规则，但当事人约定适用的仲裁规则将损害仲裁地的公共利益、与仲裁地法律法规的强制性规定相抵触的情形除外。", "在本市进行仲裁活动的当事人可以约定仲裁程序适用的仲裁规则，包括仲裁机构以及境内外仲裁机构在本市设立的分支机构、业务机构仲裁规则，香港特别行政区、澳门特别行政区或者其他国家、地区仲裁规则，以及国际通行的仲裁规则", "当事人约定适用的仲裁规则将损害仲裁地的公共利益、与仲裁地法律法规的强制性规定相抵触的情形", .option⟩
theorem rule_30f6a0731878_26 (e : Evidence) :
    (review check_30f6a0731878_26 e = .setAside ↔ e.generalCase check_30f6a0731878_26.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_30f6a0731878_26.exception = .yes) ∧
    (e.generalCase check_30f6a0731878_26.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_30f6a0731878_26.exception = .no → review check_30f6a0731878_26 e = active check_30f6a0731878_26 e) :=
  ⟨exception_iff check_30f6a0731878_26 e, ordinary check_30f6a0731878_26 e⟩
example : tests check_30f6a0731878_26 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .chosen, .notChosen, .pending] := by rfl

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文节选
第十六条（节选）　行政决策不得因行政首长的更换而停止执行或者暂缓执行，但因法定事由并经法定程序的除外。
禁止分支的明文例外
-/
def check_d6ee9170b8fc_16 : Rule :=
  ⟨"行政决策不得因行政首长的更换而停止执行或者暂缓执行，但因法定事由并经法定程序的除外。", "行政决策不得因行政首长的更换而停止执行或者暂缓执行", "因法定事由并经法定程序的", .ban⟩
theorem rule_d6ee9170b8fc_16 (e : Evidence) :
    (review check_d6ee9170b8fc_16 e = .setAside ↔ e.generalCase check_d6ee9170b8fc_16.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_d6ee9170b8fc_16.exception = .yes) ∧
    (e.generalCase check_d6ee9170b8fc_16.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_d6ee9170b8fc_16.exception = .no → review check_d6ee9170b8fc_16 e = active check_d6ee9170b8fc_16 e) :=
  ⟨exception_iff check_d6ee9170b8fc_16 e, ordinary check_d6ee9170b8fc_16 e⟩
example : tests check_d6ee9170b8fc_16 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

/- 《广州市博物馆规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270fcd69bf
原文节选
第七条（节选）　市、区人民政府新建的博物馆选址应当位于交通便利、市政设施配套良好的区域或者本市规划重点发展建设的城市新区内，但依托古遗址、文物建筑、历史建筑、名人故居、旧址等设立的博物馆除外。
义务分支的明文例外
-/
def check_a7d4bffbd845_7 : Rule :=
  ⟨"市、区人民政府新建的博物馆选址应当位于交通便利、市政设施配套良好的区域或者本市规划重点发展建设的城市新区内，但依托古遗址、文物建筑、历史建筑、名人故居、旧址等设立的博物馆除外。", "市、区人民政府新建的博物馆选址应当位于交通便利、市政设施配套良好的区域或者本市规划重点发展建设的城市新区内", "依托古遗址、文物建筑、历史建筑、名人故居、旧址等设立的博物馆", .duty⟩
theorem rule_a7d4bffbd845_7 (e : Evidence) :
    (review check_a7d4bffbd845_7 e = .setAside ↔ e.generalCase check_a7d4bffbd845_7.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_a7d4bffbd845_7.exception = .yes) ∧
    (e.generalCase check_a7d4bffbd845_7.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_a7d4bffbd845_7.exception = .no → review check_a7d4bffbd845_7 e = active check_a7d4bffbd845_7 e) :=
  ⟨exception_iff check_a7d4bffbd845_7 e, ordinary check_a7d4bffbd845_7 e⟩
example : tests check_a7d4bffbd845_7 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《广州市非机动车和摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b6daa6966a2
原文节选
第十六条（节选）　禁止利用人力三轮车、残疾人机动轮椅车、电动自行车等非机动车和摩托车从事经营性客运或者货运活动，但人力三轮车按照本规定第三十三条第三款规定在专业批发市场内进行运货的除外。
禁止分支的明文例外
-/
def check_670724c0a563_16 : Rule :=
  ⟨"禁止利用人力三轮车、残疾人机动轮椅车、电动自行车等非机动车和摩托车从事经营性客运或者货运活动，但人力三轮车按照本规定第三十三条第三款规定在专业批发市场内进行运货的除外。", "禁止利用人力三轮车、残疾人机动轮椅车、电动自行车等非机动车和摩托车从事经营性客运或者货运活动", "人力三轮车按照本规定第三十三条第三款规定在专业批发市场内进行运货的", .ban⟩
theorem rule_670724c0a563_16 (e : Evidence) :
    (review check_670724c0a563_16 e = .setAside ↔ e.generalCase check_670724c0a563_16.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_670724c0a563_16.exception = .yes) ∧
    (e.generalCase check_670724c0a563_16.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_670724c0a563_16.exception = .no → review check_670724c0a563_16 e = active check_670724c0a563_16 e) :=
  ⟨exception_iff check_670724c0a563_16 e, ordinary check_670724c0a563_16 e⟩
example : tests check_670724c0a563_16 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

/- 《广州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed79c52d36
原文节选
第三十三条（节选）　检察、监察和审计机关采取上述措施获取的有关资料、信息不得向社会公开，但因履行职责需要并经其主要负责人批准的除外。
禁止分支的明文例外
-/
def check_d5f65e098446_33 : Rule :=
  ⟨"检察、监察和审计机关采取上述措施获取的有关资料、信息不得向社会公开，但因履行职责需要并经其主要负责人批准的除外。", "检察、监察和审计机关采取上述措施获取的有关资料、信息不得向社会公开", "因履行职责需要并经其主要负责人批准的", .ban⟩
theorem rule_d5f65e098446_33 (e : Evidence) :
    (review check_d5f65e098446_33 e = .setAside ↔ e.generalCase check_d5f65e098446_33.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_d5f65e098446_33.exception = .yes) ∧
    (e.generalCase check_d5f65e098446_33.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_d5f65e098446_33.exception = .no → review check_d5f65e098446_33 e = active check_d5f65e098446_33 e) :=
  ⟨exception_iff check_d5f65e098446_33 e, ordinary check_d5f65e098446_33 e⟩
example : tests check_d5f65e098446_33 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

end LocalLaw.Supplement
