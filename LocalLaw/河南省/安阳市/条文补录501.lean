import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《安阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed888e7a274c3
原文节选
第二十八条（节选）　配套建设的中小学校、幼儿园建设项目竣工验收时，验收组织单位应当通知教育行政部门参加。
阶段义务
-/
def check_1854fdbb75aa_28 : Clause := .duty "配套建设的中小学校、幼儿园建设项目竣工验收时" "验收组织单位" "通知教育行政部门参加"
theorem rule_1854fdbb75aa_28 (f : Key → Fact) :
    evaluate check_1854fdbb75aa_28 f = .opposed ↔ Opposed check_1854fdbb75aa_28 f :=
  opposed_iff _ _
example : probes check_1854fdbb75aa_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e036e984977
原文节选
第十四条（节选）　市人民代表大会及其常务委员会、市人民政府制定涉及卫河的地方性法规、政府规章时，应当加强与焦作市、新乡市、鹤壁市、濮阳市人民政府和海河水利委员会及其所属管理机构在立项、起草、调研、论证和实施等各个环节的沟通与协作。
阶段义务
-/
def check_47cf90c40795_14 : Clause := .duty "市人民代表大会及其常务委员会、市人民政府制定涉及卫河的地方性法规、政府规章时" "" "加强与焦作市、新乡市、鹤壁市、濮阳市人民政府和海河水利委员会及其所属管理机构在立项、起草、调研、论证和实施等各个环节的沟通与协作"
theorem rule_47cf90c40795_14 (f : Key → Fact) :
    evaluate check_47cf90c40795_14 f = .opposed ↔ Opposed check_47cf90c40795_14 f :=
  opposed_iff _ _
example : probes check_47cf90c40795_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e036e984977
原文节选
第二十一条（节选）　市、县人民政府及其有关部门编制相关规划时，应当严格落实生态保护红线、环境质量底线、资源利用上线和生态环境准入清单等要求。
阶段义务
-/
def check_47cf90c40795_21 : Clause := .duty "市、县人民政府及其有关部门编制相关规划时" "" "严格落实生态保护红线、环境质量底线、资源利用上线和生态环境准入清单等要求"
theorem rule_47cf90c40795_21 (f : Key → Fact) :
    evaluate check_47cf90c40795_21 f = .opposed ↔ Opposed check_47cf90c40795_21 f :=
  opposed_iff _ _
example : probes check_47cf90c40795_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016913d21de30ee5
原文节选
第十一条（节选）　城市绿线划定后，任何单位和个人不得擅自变更和调整。
阶段禁止
-/
def check_8fc54c951ed8_11 : Clause := .ban "城市绿线划定后" "任何单位和个人" "擅自变更和调整"
theorem rule_8fc54c951ed8_11 (f : Key → Fact) :
    evaluate check_8fc54c951ed8_11 f = .opposed ↔ Opposed check_8fc54c951ed8_11 f :=
  opposed_iff _ _
example : probes check_8fc54c951ed8_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016913d21de30ee5
原文节选
第十七条（节选）　建设单位向城乡规划主管部门报送建设工程设计方案时，应当同时报送建设工程附属绿化工程设计方案。
阶段义务
-/
def check_8fc54c951ed8_17 : Clause := .duty "建设单位向城乡规划主管部门报送建设工程设计方案时" "" "同时报送建设工程附属绿化工程设计方案"
theorem rule_8fc54c951ed8_17 (f : Key → Fact) :
    evaluate check_8fc54c951ed8_17 f = .opposed ↔ Opposed check_8fc54c951ed8_17 f :=
  opposed_iff _ _
example : probes check_8fc54c951ed8_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919803bfc95465
原文节选
第八条（节选）　编制海绵城市建设专项规划时，应当广泛听取有关部门、专家和社会公众的意见。
阶段义务
-/
def check_91f45789c93e_8 : Clause := .duty "编制海绵城市建设专项规划时" "" "广泛听取有关部门、专家和社会公众的意见"
theorem rule_91f45789c93e_8 (f : Key → Fact) :
    evaluate check_91f45789c93e_8 f = .opposed ↔ Opposed check_91f45789c93e_8 f :=
  opposed_iff _ _
example : probes check_91f45789c93e_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91eb3dce31a6
原文节选
第二十三条（节选）　调整居民管道燃气销售价格时，应当采取听证会等方式征求意见。
阶段义务
-/
def check_d80167cab51c_23 : Clause := .duty "调整居民管道燃气销售价格时" "" "采取听证会等方式征求意见"
theorem rule_d80167cab51c_23 (f : Key → Fact) :
    evaluate check_d80167cab51c_23 f = .opposed ↔ Opposed check_d80167cab51c_23 f :=
  opposed_iff _ _
example : probes check_d80167cab51c_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91eb3dce31a6
原文节选
第二十五条（节选）　安全隐患消除后，管道燃气经营者应当及时恢复供气。
阶段义务
-/
def check_d80167cab51c_25 : Clause := .duty "安全隐患消除后" "管道燃气经营者" "及时恢复供气"
theorem rule_d80167cab51c_25 (f : Key → Fact) :
    evaluate check_d80167cab51c_25 f = .opposed ↔ Opposed check_d80167cab51c_25 f :=
  opposed_iff _ _
example : probes check_d80167cab51c_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
