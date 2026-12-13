import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《徐州市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d419d71336
原文节选
第十九条（节选）　学前教育机构实行等级评估制度。
制度运行与推行核对
-/
def check_1c57a82d2139_19 : Rule :=
  ⟨"学前教育机构", .stated, "", .operate, none, "等级评估制度"⟩
theorem rule_1c57a82d2139_19 (e : Evidence) :
    review check_1c57a82d2139_19 e = .matched ↔ confirmed check_1c57a82d2139_19 e :=
  matched_iff check_1c57a82d2139_19 e
example : tests check_1c57a82d2139_19 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《徐州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0806fc2210f59
原文节选
第十条（节选）　市容和环境卫生工作实行责任区制度。
制度运行与推行核对
-/
def check_8f2932b79cb1_10 : Rule :=
  ⟨"市容和环境卫生工作", .stated, "", .operate, none, "责任区制度"⟩
theorem rule_8f2932b79cb1_10 (e : Evidence) :
    review check_8f2932b79cb1_10 e = .matched ↔ confirmed check_8f2932b79cb1_10 e :=
  matched_iff check_8f2932b79cb1_10 e
example : tests check_8f2932b79cb1_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《徐州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807183a71c1b
原文节选
第十七条（节选）　本市实行装修垃圾管理责任人制度。
制度运行与推行核对
-/
def check_9489090903e0_17 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "装修垃圾管理责任人制度"⟩
theorem rule_9489090903e0_17 (e : Evidence) :
    review check_9489090903e0_17 e = .matched ↔ confirmed check_9489090903e0_17 e :=
  matched_iff check_9489090903e0_17 e
example : tests check_9489090903e0_17 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《徐州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807183a71c1b
原文节选
第二十五条（节选）　建筑垃圾管理实行信用管理制度。
制度运行与推行核对
-/
def check_9489090903e0_25 : Rule :=
  ⟨"建筑垃圾管理", .stated, "", .operate, none, "信用管理制度"⟩
theorem rule_9489090903e0_25 (e : Evidence) :
    review check_9489090903e0_25 e = .matched ↔ confirmed check_9489090903e0_25 e :=
  matched_iff check_9489090903e0_25 e
example : tests check_9489090903e0_25 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《徐州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d279a311d0
原文节选
第九条（节选）　河道采砂实行许可制度。
制度运行与推行核对
-/
def check_0080b88d8c11_9 : Rule :=
  ⟨"河道采砂", .stated, "", .operate, none, "许可制度"⟩
theorem rule_0080b88d8c11_9 (e : Evidence) :
    review check_0080b88d8c11_9 e = .matched ↔ confirmed check_0080b88d8c11_9 e :=
  matched_iff check_0080b88d8c11_9 e
example : tests check_0080b88d8c11_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《徐州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412a6efe20d7
原文节选
第二十二条（节选）　淮海战役红色资源实行保护责任人制度。
制度运行与推行核对
-/
def check_735915ceab09_22 : Rule :=
  ⟨"淮海战役红色资源", .stated, "", .operate, none, "保护责任人制度"⟩
theorem rule_735915ceab09_22 (e : Evidence) :
    review check_735915ceab09_22 e = .matched ↔ confirmed check_735915ceab09_22 e :=
  matched_iff check_735915ceab09_22 e
example : tests check_735915ceab09_22 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《徐州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080710edf7160
原文节选
第四十二条（节选）　生活垃圾管理实行信用管理制度。
制度运行与推行核对
-/
def check_ccf36245318f_42 : Rule :=
  ⟨"生活垃圾管理", .stated, "", .operate, none, "信用管理制度"⟩
theorem rule_ccf36245318f_42 (e : Evidence) :
    review check_ccf36245318f_42 e = .matched ↔ confirmed check_ccf36245318f_42 e :=
  matched_iff check_ccf36245318f_42 e
example : tests check_ccf36245318f_42 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《徐州市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef12cb50a37
原文节选
第十九条（节选）　市、县（市）、区人民政府及其卫生健康等部门以及相关单位依法健全社会心理疏导和危机干预机制，
制度建设动作核对
-/
def check_a94ebaa7eec6_19 : Rule :=
  ⟨"市、县（市）、区人民政府及其卫生健康等部门以及相关单位", .stated, "依法", .strengthen, none, "社会心理疏导和危机干预机制"⟩
theorem rule_a94ebaa7eec6_19 (e : Evidence) :
    review check_a94ebaa7eec6_19 e = .matched ↔ confirmed check_a94ebaa7eec6_19 e :=
  matched_iff check_a94ebaa7eec6_19 e
example : tests check_a94ebaa7eec6_19 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《徐州市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807214c50f65
原文节选
第三十二条（节选）　本市与宿迁市建立骆马湖区域水环境保护协同机制，
制度建设动作核对
-/
def check_1933e621584d_32 : Rule :=
  ⟨"本市与宿迁市", .stated, "", .establish, none, "骆马湖区域水环境保护协同机制"⟩
theorem rule_1933e621584d_32 (e : Evidence) :
    review check_1933e621584d_32 e = .matched ↔ confirmed check_1933e621584d_32 e :=
  matched_iff check_1933e621584d_32 e
example : tests check_1933e621584d_32 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《徐州市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807214c50f65
原文节选
第三十六条（节选）　市人民政府及其有关部门与宿迁市人民政府及其有关部门建立骆马湖水环境联合监测体系，
制度建设动作核对
-/
def check_1933e621584d_36 : Rule :=
  ⟨"市人民政府及其有关部门与宿迁市人民政府及其有关部门", .stated, "", .establish, none, "骆马湖水环境联合监测体系"⟩
theorem rule_1933e621584d_36 (e : Evidence) :
    review check_1933e621584d_36 e = .matched ↔ confirmed check_1933e621584d_36 e :=
  matched_iff check_1933e621584d_36 e
example : tests check_1933e621584d_36 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《徐州市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807214c50f65
原文节选
第三十七条（节选）　市人民政府及其有关部门与宿迁市人民政府及其有关部门建立协同执法机制，
制度建设动作核对
-/
def check_1933e621584d_37 : Rule :=
  ⟨"市人民政府及其有关部门与宿迁市人民政府及其有关部门", .stated, "", .establish, none, "协同执法机制"⟩
theorem rule_1933e621584d_37 (e : Evidence) :
    review check_1933e621584d_37 e = .matched ↔ confirmed check_1933e621584d_37 e :=
  matched_iff check_1933e621584d_37 e
example : tests check_1933e621584d_37 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
