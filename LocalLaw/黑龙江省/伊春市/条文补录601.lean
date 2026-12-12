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

/- 《伊春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d
原文节选
第十六条（节选）　需要改变城市、镇总体规划强制性内容的，应当按照程序先修改城市、镇总体规划。
分句条件义务
-/
def check_e661935c6fa3_16 : Branch := ⟨.d, "需要改变城市、镇总体规划强制性内容的", "", "按照程序先修改城市、镇总体规划", ""⟩
theorem rule_e661935c6fa3_16 (e) :
    evaluate check_e661935c6fa3_16 e = .opposed ↔ Violated check_e661935c6fa3_16 e :=
  conflict_iff _ _
example : tests check_e661935c6fa3_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《伊春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d
原文节选
第十七条（节选）　修改城市设计的，应当按照原批准程序进行；
分句条件义务
-/
def check_e661935c6fa3_17 : Branch := ⟨.d, "修改城市设计的", "", "按照原批准程序进行", ""⟩
theorem rule_e661935c6fa3_17 (e) :
    evaluate check_e661935c6fa3_17 e = .opposed ↔ Violated check_e661935c6fa3_17 e :=
  conflict_iff _ _
example : tests check_e661935c6fa3_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《伊春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d
原文节选
第二十八条（节选）　与地面建设工程一并开发利用地下空间的，应当与地面建设工程一并办理规划审批；
分句条件义务
-/
def check_e661935c6fa3_28 : Branch := ⟨.d, "与地面建设工程一并开发利用地下空间的", "", "与地面建设工程一并办理规划审批", ""⟩
theorem rule_e661935c6fa3_28 (e) :
    evaluate check_e661935c6fa3_28 e = .opposed ↔ Violated check_e661935c6fa3_28 e :=
  conflict_iff _ _
example : tests check_e661935c6fa3_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《伊春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d
原文节选
第四十九条（节选）　被监督检查的单位和人员应当予以配合，不得妨碍和阻挠依法进行的监督检查活动。
义务与禁止
-/
def check_e661935c6fa3_49 : Branch := ⟨.db, "", "被监督检查的单位和人员", "予以配合", "妨碍和阻挠依法进行的监督检查活动"⟩
theorem rule_e661935c6fa3_49 (e) :
    evaluate check_e661935c6fa3_49 e = .opposed ↔ Violated check_e661935c6fa3_49 e :=
  conflict_iff _ _
example : tests check_e661935c6fa3_49 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《伊春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d
原文节选
第五十二条（节选）　不属于本部门职责范围的，应当及时转告相关部门并告知举报人。
分句条件义务
-/
def check_e661935c6fa3_52 : Branch := ⟨.d, "不属于本部门职责范围的", "", "及时转告相关部门并告知举报人", ""⟩
theorem rule_e661935c6fa3_52 (e) :
    evaluate check_e661935c6fa3_52 e = .opposed ↔ Violated check_e661935c6fa3_52 e :=
  conflict_iff _ _
example : tests check_e661935c6fa3_52 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《伊春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b23c3d6b85
原文节选
第二十四条（节选）　市政、通信、电力、交通等公共设施建设影响城市绿化的，建设单位应当在施工前告知绿化管理责任单位，并按照有关规定采取相应的保护措施。
条件下的两项义务
-/
def check_e84057daca7b_24 : Branch := ⟨.dd, "市政、通信、电力、交通等公共设施建设影响城市绿化的", "建设单位", "在施工前告知绿化管理责任单位", "按照有关规定采取相应的保护措施"⟩
theorem rule_e84057daca7b_24 (e) :
    evaluate check_e84057daca7b_24 e = .opposed ↔ Violated check_e84057daca7b_24 e :=
  conflict_iff _ _
example : tests check_e84057daca7b_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《伊春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b23c3d6b85
原文节选
第二十五条（节选）　为保证管线和交通设施的安全使用需要修剪树木时，应当在城市绿化行政主管部门指导下，按照兼顾管线、交通设施的安全使用和树木正常生长的原则进行修剪。
分句条件义务
-/
def check_e84057daca7b_25 : Branch := ⟨.d, "为保证管线和交通设施的安全使用需要修剪树木时", "", "在城市绿化行政主管部门指导下，按照兼顾管线、交通设施的安全使用和树木正常生长的原则进行修剪", ""⟩
theorem rule_e84057daca7b_25 (e) :
    evaluate check_e84057daca7b_25 e = .opposed ↔ Violated check_e84057daca7b_25 e :=
  conflict_iff _ _
example : tests check_e84057daca7b_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《伊春市红松保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ac98399741f3
原文节选
第十三条（节选）　发现红松遭受危害、损害的，应当向红松保护行政主管部门或者森林经营单位报告；
分句条件义务
-/
def check_5c992a948841_13 : Branch := ⟨.d, "发现红松遭受危害、损害的", "", "向红松保护行政主管部门或者森林经营单位报告", ""⟩
theorem rule_5c992a948841_13 (e) :
    evaluate check_5c992a948841_13 e = .opposed ↔ Violated check_5c992a948841_13 e :=
  conflict_iff _ _
example : tests check_5c992a948841_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《伊春市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01e5cd9c054cf
原文节选
第九条（节选）　餐厨废弃物产生、收运、处置单位和其他生产经营者应当采取防扬散、防流失、防渗漏或者其他防止污染环境的措施，不得擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧餐厨废弃物。
义务与禁止
-/
def check_7e07b7ef9d38_9 : Branch := ⟨.db, "", "餐厨废弃物产生、收运、处置单位和其他生产经营者", "采取防扬散、防流失、防渗漏或者其他防止污染环境的措施", "擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧餐厨废弃物"⟩
theorem rule_7e07b7ef9d38_9 (e) :
    evaluate check_7e07b7ef9d38_9 e = .opposed ↔ Violated check_7e07b7ef9d38_9 e :=
  conflict_iff _ _
example : tests check_7e07b7ef9d38_9 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《伊春市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01e5cd9c054cf
原文节选
第十五条（节选）　确有必要关闭、闲置或者拆除的，应当经市、县级市容环境卫生主管部门商同级生态环境主管部门同意后核准，并采取防止污染环境的措施。
条件下的两项义务
-/
def check_7e07b7ef9d38_15 : Branch := ⟨.dd, "确有必要关闭、闲置或者拆除的", "", "经市、县级市容环境卫生主管部门商同级生态环境主管部门同意后核准", "采取防止污染环境的措施"⟩
theorem rule_7e07b7ef9d38_15 (e) :
    evaluate check_7e07b7ef9d38_15 e = .opposed ↔ Violated check_7e07b7ef9d38_15 e :=
  conflict_iff _ _
example : tests check_7e07b7ef9d38_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
