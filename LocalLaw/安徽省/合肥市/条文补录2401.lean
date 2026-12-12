import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《合肥市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406b197feb
原文节选
第十九条（节选）　法规草案应当在合肥人大网站、《合肥日报》和其他媒体上公布，
公示公开要求
-/
def check_85032ca7f8cb_19 : Rule := ⟨"法规草案", none, "在合肥人大网站、《合肥日报》和其他媒体上", none, .publish, "公布", ""⟩
theorem rule_85032ca7f8cb_19 (e : Evidence) :
    review check_85032ca7f8cb_19 e = .missing ↔ gap check_85032ca7f8cb_19 e :=
  gap_iff check_85032ca7f8cb_19 e
example : tests check_85032ca7f8cb_19 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《合肥市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406b197feb
原文节选
第三十五条（节选）　市人民政府及其主管部门对市人民代表大会及其常务委员会制定的有关法规作出的具体应用问题的解释，应当报市人民代表大会常务委员会备案。
登记备案要求
-/
def check_85032ca7f8cb_35 : Rule := ⟨"市人民政府及其主管部门对市人民代表大会及其常务委员会制定的有关法规作出的具体应用问题的解释，", none, "报市人民代表大会常务委员会", none, .register, "备案", ""⟩
theorem rule_85032ca7f8cb_35 (e : Evidence) :
    review check_85032ca7f8cb_35 e = .missing ↔ gap check_85032ca7f8cb_35 e :=
  gap_iff check_85032ca7f8cb_35 e
example : tests check_85032ca7f8cb_35 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《合肥市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406b197feb
原文节选
第四十一条（节选）　公布时应当载明该法规通过和批准的机关、时间。
登记备案要求
-/
def check_85032ca7f8cb_41 : Rule := ⟨"公布时", none, "", none, .register, "载明", "该法规通过和批准的机关、时间"⟩
theorem rule_85032ca7f8cb_41 (e : Evidence) :
    review check_85032ca7f8cb_41 e = .missing ↔ gap check_85032ca7f8cb_41 e :=
  gap_iff check_85032ca7f8cb_41 e
example : tests check_85032ca7f8cb_41 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《合肥市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efd450eb73ff
原文节选
第十条（节选）　首次业主大会会议召开后，业主大会筹备组应当将筹备经费的使用情况在物业管理区域内显著位置公示，
公示公开要求
-/
def check_acefd529c497_10 : Rule := ⟨"首次业主大会会议召开后，业主大会筹备组", none, "将筹备经费的使用情况在物业管理区域内显著位置", none, .publish, "公示", ""⟩
theorem rule_acefd529c497_10 (e : Evidence) :
    review check_acefd529c497_10 e = .missing ↔ gap check_acefd529c497_10 e :=
  gap_iff check_acefd529c497_10 e
example : tests check_acefd529c497_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《合肥市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efd450eb73ff
原文节选
第二十条（节选）　物业承接查验结果应当在住宅小区显著位置公开。
公示公开要求
-/
def check_acefd529c497_20 : Rule := ⟨"物业承接查验结果", none, "在住宅小区显著位置", none, .publish, "公开", ""⟩
theorem rule_acefd529c497_20 (e : Evidence) :
    review check_acefd529c497_20 e = .missing ↔ gap check_acefd529c497_20 e :=
  gap_iff check_acefd529c497_20 e
example : tests check_acefd529c497_20 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《合肥市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efd450eb73ff
原文节选
第二十九条（节选）　物业服务收费实行市场调节价的，市物业管理主管部门应当发布住宅小区物业服务项目清单，
公示公开要求
-/
def check_acefd529c497_29 : Rule := ⟨"物业服务收费实行市场调节价的，市物业管理主管部门", none, "", none, .publish, "发布", "住宅小区物业服务项目清单"⟩
theorem rule_acefd529c497_29 (e : Evidence) :
    review check_acefd529c497_29 e = .missing ↔ gap check_acefd529c497_29 e :=
  gap_iff check_acefd529c497_29 e
example : tests check_acefd529c497_29 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《合肥市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847
原文节选
第二条（节选）　县（市）区人民政府应当将辖区内实施城市化管理的区域向社会公布。
公示公开要求
-/
def check_c30e87c6a164_2 : Rule := ⟨"县（市）区人民政府", none, "将辖区内实施城市化管理的区域", some "向社会", .publish, "公布", ""⟩
theorem rule_c30e87c6a164_2 (e : Evidence) :
    review check_c30e87c6a164_2 e = .missing ↔ gap check_c30e87c6a164_2 e :=
  gap_iff check_c30e87c6a164_2 e
example : tests check_c30e87c6a164_2 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市文物保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ae68e419c
原文节选
第二十条（节选）　其他区域的总用地面积三万平方米以上的工程项目，建设单位应当在建设前将该项目报文物行政主管部门备案。
登记备案要求
-/
def check_c88ce677dfa7_20 : Rule := ⟨"其他区域的总用地面积三万平方米以上的工程项目，建设单位", none, "在建设前将该项目报文物行政主管部门", none, .register, "备案", ""⟩
theorem rule_c88ce677dfa7_20 (e : Evidence) :
    review check_c88ce677dfa7_20 e = .missing ↔ gap check_c88ce677dfa7_20 e :=
  gap_iff check_c88ce677dfa7_20 e
example : tests check_c88ce677dfa7_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《合肥市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8273c0ffa
原文节选
第四十九条（节选）　对可能危及人、畜、禽、鱼类生命安全的恶性水污染事故，应当向受水体影响的沿岸居民通报；
通知告知要求
-/
def check_9dc5c5065217_49 : Rule := ⟨"对可能危及人、畜、禽、鱼类生命安全的恶性水污染事故，", none, "向受水体影响的沿岸居民", none, .notify, "通报", ""⟩
theorem rule_9dc5c5065217_49 (e : Evidence) :
    review check_9dc5c5065217_49 e = .missing ↔ gap check_9dc5c5065217_49 e :=
  gap_iff check_9dc5c5065217_49 e
example : tests check_9dc5c5065217_49 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《合肥市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ced99bd4024
原文节选
第二十七条（节选）　总河长、副总河长、河长名单应当向社会公布。
公示公开要求
-/
def check_537a7c9d3a5a_27 : Rule := ⟨"总河长、副总河长、河长名单", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_537a7c9d3a5a_27 (e : Evidence) :
    review check_537a7c9d3a5a_27 e = .missing ↔ gap check_537a7c9d3a5a_27 e :=
  gap_iff check_537a7c9d3a5a_27 e
example : tests check_537a7c9d3a5a_27 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《合肥市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283825ae779e
原文节选
第十二条（节选）　财政部门应当在10日内将采纳初审意见的情况向财经（预算）工委通报。
通知告知要求
-/
def check_b0a200cd1d0b_12 : Rule := ⟨"财政部门", none, "在10日内将采纳初审意见的情况向财经（预算）工委", none, .notify, "通报", ""⟩
theorem rule_b0a200cd1d0b_12 (e : Evidence) :
    review check_b0a200cd1d0b_12 e = .missing ↔ gap check_b0a200cd1d0b_12 e :=
  gap_iff check_b0a200cd1d0b_12 e
example : tests check_b0a200cd1d0b_12 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
