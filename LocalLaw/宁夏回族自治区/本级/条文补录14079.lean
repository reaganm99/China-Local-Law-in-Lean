import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《宁夏回族自治区人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723b4e29485afd
原文节选
第十二条（节选）　新组建的，应当提请任命；
条件与行为同案核对
-/
def check_68a99bfa92ab_12 : Rule :=
  ⟨"新组建", .condition, .duty, "提请任命"⟩
theorem rule_68a99bfa92ab_12 (e : Evidence) :
    review check_68a99bfa92ab_12 e = present check_68a99bfa92ab_12.mode ↔ matched check_68a99bfa92ab_12 e :=
  present_iff check_68a99bfa92ab_12 e
example : tests check_68a99bfa92ab_12 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《宁夏回族自治区城镇地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828fc766bce
原文节选
第三十二条（节选）　地下管线权属单位废弃地下管线的，应当向城乡规划主管部门和地下管线综合管理部门备案，
条件与行为同案核对
-/
def check_fbf0b50c0bdb_32 : Rule :=
  ⟨"地下管线权属单位废弃地下管线", .condition, .duty, "向城乡规划主管部门和地下管线综合管理部门备案"⟩
theorem rule_fbf0b50c0bdb_32 (e : Evidence) :
    review check_fbf0b50c0bdb_32 e = present check_fbf0b50c0bdb_32.mode ↔ matched check_fbf0b50c0bdb_32 e :=
  present_iff check_fbf0b50c0bdb_32 e
example : tests check_fbf0b50c0bdb_32 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d94b3670c39
原文节选
第十五条（节选）　居民委员会成员因故不能继续担任职务的，可以书面向居民委员会提出辞职申请，
条件与行为同案核对
-/
def check_db5c74670888_15 : Rule :=
  ⟨"居民委员会成员因故不能继续担任职务", .condition, .option, "书面向居民委员会提出辞职申请"⟩
theorem rule_db5c74670888_15 (e : Evidence) :
    review check_db5c74670888_15 e = present check_db5c74670888_15.mode ↔ matched check_db5c74670888_15 e :=
  present_iff check_db5c74670888_15 e
example : tests check_db5c74670888_15 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b808d7aec
原文节选
第四条（节选）　公民在行使集会、游行、示威的权利时，必须遵守宪法和法律，
参照事件与行动次序核对
-/
def check_a9b58b671801_4 : Rule :=
  ⟨"公民在行使集会、游行、示威的权利", .during, .duty, "遵守宪法和法律"⟩
theorem rule_a9b58b671801_4 (e : Evidence) :
    review check_a9b58b671801_4 e = present check_a9b58b671801_4.mode ↔ matched check_a9b58b671801_4 e :=
  present_iff check_a9b58b671801_4 e
example : tests check_a9b58b671801_4 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

/- 《宁夏回族自治区审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8141c89c1fa6
原文节选
第三十五条（节选）　审计组对审计事项进行审计后，应当向审计机关提出审计组的审计报告，
参照事件与行动次序核对
-/
def check_4fb2fbdb2a09_35 : Rule :=
  ⟨"审计组对审计事项进行审计", .after, .duty, "向审计机关提出审计组的审计报告"⟩
theorem rule_4fb2fbdb2a09_35 (e : Evidence) :
    review check_4fb2fbdb2a09_35 e = present check_4fb2fbdb2a09_35.mode ↔ matched check_4fb2fbdb2a09_35 e :=
  present_iff check_4fb2fbdb2a09_35 e
example : tests check_4fb2fbdb2a09_35 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .wrongOccasion, .fulfilled] := by rfl

/- 《宁夏回族自治区抗旱防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf43400f27
原文节选
第二十五条（节选）　任何单位和个人发现灾害征兆和承担抗旱防汛功能的工程出现险情的，应当立即向抗旱防汛指挥机构、有关部门或者当地人民政府报告；
条件与行为同案核对
-/
def check_d4cfe08f06ad_25 : Rule :=
  ⟨"任何单位和个人发现灾害征兆和承担抗旱防汛功能的工程出现险情", .condition, .duty, "立即向抗旱防汛指挥机构、有关部门或者当地人民政府报告"⟩
theorem rule_d4cfe08f06ad_25 (e : Evidence) :
    review check_d4cfe08f06ad_25 e = present check_d4cfe08f06ad_25.mode ↔ matched check_d4cfe08f06ad_25 e :=
  present_iff check_d4cfe08f06ad_25 e
example : tests check_d4cfe08f06ad_25 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《宁夏回族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd2528d288d
原文节选
第四十八条（节选）　村民对选举程序或者选举结果有异议的，可以向乡、镇人民代表大会和人民政府或者县（市、区）人民代表大会常务委员会和人民政府及其有关部门提出书面申诉，
条件与行为同案核对
-/
def check_03e8974e4416_48 : Rule :=
  ⟨"村民对选举程序或者选举结果有异议", .condition, .option, "向乡、镇人民代表大会和人民政府或者县（市、区）人民代表大会常务委员会和人民政府及其有关部门提出书面申诉"⟩
theorem rule_03e8974e4416_48 (e : Evidence) :
    review check_03e8974e4416_48 e = present check_03e8974e4416_48.mode ↔ matched check_03e8974e4416_48 e :=
  present_iff check_03e8974e4416_48 e
example : tests check_03e8974e4416_48 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《宁夏回族自治区污染物排放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bdb03839b8
原文节选
第十五条（节选）　取得排污许可证的，应当按照排污许可证核定事项排放污染物。
条件与行为同案核对
-/
def check_bed5e5192b3f_15 : Rule :=
  ⟨"取得排污许可证", .condition, .duty, "按照排污许可证核定事项排放污染物"⟩
theorem rule_bed5e5192b3f_15 (e : Evidence) :
    review check_bed5e5192b3f_15 e = present check_bed5e5192b3f_15.mode ↔ matched check_bed5e5192b3f_15 e :=
  present_iff check_bed5e5192b3f_15 e
example : tests check_bed5e5192b3f_15 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《宁夏回族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea
原文节选
第二十七条（节选）　餐饮等行业的生产经营单位使用燃气的，应当依法配备安全生产管理人员，
条件与行为同案核对
-/
def check_31dd8a21a374_27 : Rule :=
  ⟨"餐饮等行业的生产经营单位使用燃气", .condition, .duty, "依法配备安全生产管理人员"⟩
theorem rule_31dd8a21a374_27 (e : Evidence) :
    review check_31dd8a21a374_27 e = present check_31dd8a21a374_27.mode ↔ matched check_31dd8a21a374_27 e :=
  present_iff check_31dd8a21a374_27 e
example : tests check_31dd8a21a374_27 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《宁夏回族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea
原文节选
第三十六条（节选）　制止无效的，应当立即报告燃气管理部门。
条件与行为同案核对
-/
def check_31dd8a21a374_36 : Rule :=
  ⟨"制止无效", .condition, .duty, "立即报告燃气管理部门"⟩
theorem rule_31dd8a21a374_36 (e : Evidence) :
    review check_31dd8a21a374_36 e = present check_31dd8a21a374_36.mode ↔ matched check_31dd8a21a374_36 e :=
  present_iff check_31dd8a21a374_36 e
example : tests check_31dd8a21a374_36 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第四十一条（节选）　业主空置物业的，应当告知物业企业，
条件与行为同案核对
-/
def check_165598f092ac_41 : Rule :=
  ⟨"业主空置物业", .condition, .duty, "告知物业企业"⟩
theorem rule_165598f092ac_41 (e : Evidence) :
    review check_165598f092ac_41 e = present check_165598f092ac_41.mode ↔ matched check_165598f092ac_41 e :=
  present_iff check_165598f092ac_41 e
example : tests check_165598f092ac_41 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《宁夏回族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284442b003b3
原文节选
第二十三条（节选）　不能进行重建或者加固改造的，应当制定详细预案，
条件与行为同案核对
-/
def check_32d46db29ecb_23 : Rule :=
  ⟨"不能进行重建或者加固改造", .condition, .duty, "制定详细预案"⟩
theorem rule_32d46db29ecb_23 (e : Evidence) :
    review check_32d46db29ecb_23 e = present check_32d46db29ecb_23.mode ↔ matched check_32d46db29ecb_23 e :=
  present_iff check_32d46db29ecb_23 e
example : tests check_32d46db29ecb_23 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
