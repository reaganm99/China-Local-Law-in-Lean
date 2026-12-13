import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《太原市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281385e75417
原文节选
第十二条（节选）　市住房公积金管理中心与分中心应当实行统一的规章制度，
制度运行与推行核对
-/
def check_9910a0d76cfa_12 : Rule :=
  ⟨"市住房公积金管理中心与分中心", .duty, "", .operate, none, "统一的规章制度"⟩
theorem rule_9910a0d76cfa_12 (e : Evidence) :
    review check_9910a0d76cfa_12 e = .matched ↔ confirmed check_9910a0d76cfa_12 e :=
  matched_iff check_9910a0d76cfa_12 e
example : tests check_9910a0d76cfa_12 =
    [.matched, .outside, .pending, .missing, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .missing, .matched, .matched] := by rfl

/- 《太原市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31
原文节选
第四条（节选）　养犬管理实行分类管理制度。
制度运行与推行核对
-/
def check_8d9d6755b5dc_4 : Rule :=
  ⟨"养犬管理", .stated, "", .operate, none, "分类管理制度"⟩
theorem rule_8d9d6755b5dc_4 (e : Evidence) :
    review check_8d9d6755b5dc_4 e = .matched ↔ confirmed check_8d9d6755b5dc_4 e :=
  matched_iff check_8d9d6755b5dc_4 e
example : tests check_8d9d6755b5dc_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《太原市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018804e1f1834749
原文节选
第四条（节选）　本市建立政府统筹、部门联动、公众参与、社会监督的历史文化名城保护工作机制。
制度建设动作核对
-/
def check_0484d56bea63_4 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "政府统筹、部门联动、公众参与、社会监督的历史文化名城保护工作机制"⟩
theorem rule_0484d56bea63_4 (e : Evidence) :
    review check_0484d56bea63_4 e = .matched ↔ confirmed check_0484d56bea63_4 e :=
  matched_iff check_0484d56bea63_4 e
example : tests check_0484d56bea63_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《太原市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c796d5da2
原文节选
第十二条（节选）　古树名木实行管护责任制度。
制度运行与推行核对
-/
def check_0b4e1c458090_12 : Rule :=
  ⟨"古树名木", .stated, "", .operate, none, "管护责任制度"⟩
theorem rule_0b4e1c458090_12 (e : Evidence) :
    review check_0b4e1c458090_12 e = .matched ↔ confirmed check_0b4e1c458090_12 e :=
  matched_iff check_0b4e1c458090_12 e
example : tests check_0b4e1c458090_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《太原市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b22f45623856
原文节选
第二十九条（节选）　本市建立培育和践行社会主义核心价值观制度，
制度建设动作核对
-/
def check_d8e921adfebe_29 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "培育和践行社会主义核心价值观制度"⟩
theorem rule_d8e921adfebe_29 (e : Evidence) :
    review check_d8e921adfebe_29 e = .matched ↔ confirmed check_d8e921adfebe_29 e :=
  matched_iff check_d8e921adfebe_29 e
example : tests check_d8e921adfebe_29 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《太原市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128713cad2f54
原文节选
第九条（节选）　城市道路建设工程实行报建制度。
制度运行与推行核对
-/
def check_4875b17260ec_9 : Rule :=
  ⟨"城市道路建设工程", .stated, "", .operate, none, "报建制度"⟩
theorem rule_4875b17260ec_9 (e : Evidence) :
    review check_4875b17260ec_9 e = .matched ↔ confirmed check_4875b17260ec_9 e :=
  matched_iff check_4875b17260ec_9 e
example : tests check_4875b17260ec_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《太原市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287138c12f4f
原文节选
第二十五条（节选）　市、县（市、区）人民政府教育行政部门对学前教育机构实行等级管理，
制度运行与推行核对
-/
def check_b700a3725558_25 : Rule :=
  ⟨"市、县（市、区）人民政府教育行政部门对学前教育机构", .stated, "", .operate, none, "等级管理"⟩
theorem rule_b700a3725558_25 (e : Evidence) :
    review check_b700a3725558_25 e = .matched ↔ confirmed check_b700a3725558_25 e :=
  matched_iff check_b700a3725558_25 e
example : tests check_b700a3725558_25 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《太原市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32
原文节选
第三十一条（节选）　按比例安排残疾人就业实行年度审核制度。
制度运行与推行核对
-/
def check_5adcd3d18e69_31 : Rule :=
  ⟨"按比例安排残疾人就业", .stated, "", .operate, none, "年度审核制度"⟩
theorem rule_5adcd3d18e69_31 (e : Evidence) :
    review check_5adcd3d18e69_31 e = .matched ↔ confirmed check_5adcd3d18e69_31 e :=
  matched_iff check_5adcd3d18e69_31 e
example : tests check_5adcd3d18e69_31 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《太原市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d664cbc7221
原文节选
第九条（节选）　本市流动人口实行居住登记和居住证管理制度。
制度运行与推行核对
-/
def check_66864027d765_9 : Rule :=
  ⟨"本市流动人口", .stated, "", .operate, none, "居住登记和居住证管理制度"⟩
theorem rule_66864027d765_9 (e : Evidence) :
    review check_66864027d765_9 e = .matched ↔ confirmed check_66864027d765_9 e :=
  matched_iff check_66864027d765_9 e
example : tests check_66864027d765_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
