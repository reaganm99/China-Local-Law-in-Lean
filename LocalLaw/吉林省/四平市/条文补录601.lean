import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《四平市城乡规划监察条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177cdb0a0514fad
原文节选
第七条（节选）　建设单位或者个人进行建筑物、构筑物、道路、管线和其他工程建设的，应当向市自然资源部门申请办理用地规划审批手续、用地批准手续和建设工程规划许可证，并按照建设工程规划许可证的规定进行建设。
条件下的两项义务
-/
def check_238cbec332b4_7 : Branch := ⟨.dd, "建设单位或者个人进行建筑物、构筑物、道路、管线和其他工程建设的", "", "向市自然资源部门申请办理用地规划审批手续、用地批准手续和建设工程规划许可证", "按照建设工程规划许可证的规定进行建设"⟩
theorem rule_238cbec332b4_7 (e) :
    evaluate check_238cbec332b4_7 e = .opposed ↔ Violated check_238cbec332b4_7 e :=
  conflict_iff _ _
example : tests check_238cbec332b4_7 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四平市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a387a6f32fdf
原文节选
第十六条（节选）　热经营企业供热能力不能满足用热需求时，供热主管部门应当及时调整其供热区域。
分句条件义务
-/
def check_efd72403a056_16 : Branch := ⟨.d, "热经营企业供热能力不能满足用热需求时", "供热主管部门", "及时调整其供热区域", ""⟩
theorem rule_efd72403a056_16 (e) :
    evaluate check_efd72403a056_16 e = .opposed ↔ Violated check_efd72403a056_16 e :=
  conflict_iff _ _
example : tests check_efd72403a056_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四平市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a387a6f32fdf
原文节选
第二十五条（节选）　热生产企业、热经营企业更新改造供热设施的，应当于每年4月底前向有关行业主管部门报备计划，并应当于每年9月底前完成工程施工。
条件下的两项义务
-/
def check_efd72403a056_25 : Branch := ⟨.dd, "热生产企业、热经营企业更新改造供热设施的", "", "于每年4月底前向有关行业主管部门报备计划", "于每年9月底前完成工程施工"⟩
theorem rule_efd72403a056_25 (e) :
    evaluate check_efd72403a056_25 e = .opposed ↔ Violated check_efd72403a056_25 e :=
  conflict_iff _ _
example : tests check_efd72403a056_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四平市小广告发布管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410a6ba7748ec
原文节选
第五条（节选）　不听劝阻和制止的，应当及时告知城市管理行政执法部门处理。
分句条件义务
-/
def check_c4fd5cca57f8_5 : Branch := ⟨.d, "不听劝阻和制止的", "", "及时告知城市管理行政执法部门处理", ""⟩
theorem rule_c4fd5cca57f8_5 (e) :
    evaluate check_c4fd5cca57f8_5 e = .opposed ↔ Violated check_c4fd5cca57f8_5 e :=
  conflict_iff _ _
example : tests check_c4fd5cca57f8_5 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四平市市区挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773960a97a43da
原文节选
第五条（节选）　影响交通安全的，应当提供交通组织方案。
分句条件义务
-/
def check_8fee130c769f_5 : Branch := ⟨.d, "影响交通安全的", "", "提供交通组织方案", ""⟩
theorem rule_8fee130c769f_5 (e) :
    evaluate check_8fee130c769f_5 e = .opposed ↔ Violated check_8fee130c769f_5 e :=
  conflict_iff _ _
example : tests check_8fee130c769f_5 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四平市市区挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773960a97a43da
原文节选
第八条（节选）　影响交通安全的，应当同时告知公安机关交通管理部门。
分句条件义务
-/
def check_8fee130c769f_8 : Branch := ⟨.d, "影响交通安全的", "", "同时告知公安机关交通管理部门", ""⟩
theorem rule_8fee130c769f_8 (e) :
    evaluate check_8fee130c769f_8 e = .opposed ↔ Violated check_8fee130c769f_8 e :=
  conflict_iff _ _
example : tests check_8fee130c769f_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四平市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452809cf0105d
原文节选
第十五条（节选）　临时停车场停止使用或者改作他用的，应当到城市管理行政执法部门办理注销手续，不得擅自停止使用或者改作他用。
条件下的义务与禁止
-/
def check_c5f4d9d4e108_15 : Branch := ⟨.db, "临时停车场停止使用或者改作他用的", "", "到城市管理行政执法部门办理注销手续", "擅自停止使用或者改作他用"⟩
theorem rule_c5f4d9d4e108_15 (e) :
    evaluate check_c5f4d9d4e108_15 e = .opposed ↔ Violated check_c5f4d9d4e108_15 e :=
  conflict_iff _ _
example : tests check_c5f4d9d4e108_15 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四平市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a36d492f36ba
原文节选
第七条（节选）　自然资源主管部门供应城市建设用地时，应当在规划条件中明确雨水年径流总量控制率等指标，并依法纳入建设项目选址、建设用地规划许可、建设工程规划许可、规划核实等环节。
条件下的两项义务
-/
def check_15444477d86f_7 : Branch := ⟨.dd, "自然资源主管部门供应城市建设用地时", "", "在规划条件中明确雨水年径流总量控制率等指标", "依法纳入建设项目选址、建设用地规划许可、建设工程规划许可、规划核实等环节"⟩
theorem rule_15444477d86f_7 (e) :
    evaluate check_15444477d86f_7 e = .opposed ↔ Violated check_15444477d86f_7 e :=
  conflict_iff _ _
example : tests check_15444477d86f_7 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四平市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828eb748f2159
原文节选
第十八条（节选）　对难以判明是否是未成年人的，应当要求其出示身份证件。
分句条件义务
-/
def check_c2289e226f3f_18 : Branch := ⟨.d, "对难以判明是否是未成年人的", "", "要求其出示身份证件", ""⟩
theorem rule_c2289e226f3f_18 (e) :
    evaluate check_c2289e226f3f_18 e = .opposed ↔ Violated check_c2289e226f3f_18 e :=
  conflict_iff _ _
example : tests check_c2289e226f3f_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四平市矛盾纠纷化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666f9c58e513d
原文节选
第七条（节选）　无法化解的，应当逐级上报，不得迟报、漏报、瞒报。
条件下的义务与禁止
-/
def check_61c55e089472_7 : Branch := ⟨.db, "无法化解的", "", "逐级上报", "迟报、漏报、瞒报"⟩
theorem rule_61c55e089472_7 (e) :
    evaluate check_61c55e089472_7 e = .opposed ↔ Violated check_61c55e089472_7 e :=
  conflict_iff _ _
example : tests check_61c55e089472_7 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四平市矛盾纠纷化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666f9c58e513d
原文节选
第十二条（节选）　调解不成的，应当告知当事人通过其他合法途径解决。
分句条件义务
-/
def check_61c55e089472_12 : Branch := ⟨.d, "调解不成的", "", "告知当事人通过其他合法途径解决", ""⟩
theorem rule_61c55e089472_12 (e) :
    evaluate check_61c55e089472_12 e = .opposed ↔ Violated check_61c55e089472_12 e :=
  conflict_iff _ _
example : tests check_61c55e089472_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
