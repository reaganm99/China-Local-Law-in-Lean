import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《乌兰察布市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190954295bc1989
原文节选
第六十六条（节选）　市人民代表大会专门委员会、常务委员会工作机构应当加强立法宣传工作，
加强工作
-/
def check_0250b44c6cf1_66 : Rule := ⟨"市人民代表大会专门委员会、常务委员会工作机构", .strengthen, "立法宣传工作"⟩
theorem rule_0250b44c6cf1_66 (e : Evidence) :
    review check_0250b44c6cf1_66 e = .missing ↔ gap check_0250b44c6cf1_66 e :=
  gap_iff check_0250b44c6cf1_66 e
example : tests check_0250b44c6cf1_66 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《乌兰察布市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019197e773381f65
原文节选
第三十八条（节选）　市、旗县人民政府及其城乡规划行政主管部门、苏木乡镇人民政府应当加强对城乡规划实施的监督检查。
加强工作
-/
def check_4e29d5ce8ad7_38 : Rule := ⟨"市、旗县人民政府及其城乡规划行政主管部门、苏木乡镇人民政府", .strengthen, "对城乡规划实施的监督检查"⟩
theorem rule_4e29d5ce8ad7_38 (e : Evidence) :
    review check_4e29d5ce8ad7_38 e = .missing ↔ gap check_4e29d5ce8ad7_38 e :=
  gap_iff check_4e29d5ce8ad7_38 e
example : tests check_4e29d5ce8ad7_38 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《乌兰察布市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0571670a846ec
原文节选
第四条（节选）　市、旗县级人民政府应当加强对生活垃圾分类管理工作的领导，
加强工作
-/
def check_233a3a071395_4 : Rule := ⟨"市、旗县级人民政府", .strengthen, "对生活垃圾分类管理工作的领导"⟩
theorem rule_233a3a071395_4 (e : Evidence) :
    review check_233a3a071395_4 e = .missing ↔ gap check_233a3a071395_4 e :=
  gap_iff check_233a3a071395_4 e
example : tests check_233a3a071395_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《乌兰察布市岱海黄旗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05715fdea397c
原文节选
第二十六条（节选）　两湖保护主管机构应当加强两湖流域日常巡查，
加强工作
-/
def check_2eef9ef52d6b_26 : Rule := ⟨"两湖保护主管机构", .strengthen, "两湖流域日常巡查"⟩
theorem rule_2eef9ef52d6b_26 (e : Evidence) :
    review check_2eef9ef52d6b_26 e = .missing ↔ gap check_2eef9ef52d6b_26 e :=
  gap_iff check_2eef9ef52d6b_26 e
example : tests check_2eef9ef52d6b_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《乌兰察布市治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4950fa8f7014
原文节选
第四条（节选）　市、旗县级人民政府应当加强对治理货物运输车辆超限超载工作的领导，
加强工作
-/
def check_bdf1d6c99213_4 : Rule := ⟨"市、旗县级人民政府", .strengthen, "对治理货物运输车辆超限超载工作的领导"⟩
theorem rule_bdf1d6c99213_4 (e : Evidence) :
    review check_bdf1d6c99213_4 e = .missing ↔ gap check_bdf1d6c99213_4 e :=
  gap_iff check_bdf1d6c99213_4 e
example : tests check_bdf1d6c99213_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《乌兰察布市治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4950fa8f7014
原文节选
第六条（节选）　市、旗县级人民政府应当加强治理货物运输车辆超限超载工作信息化建设和运用，
加强工作
-/
def check_bdf1d6c99213_6 : Rule := ⟨"市、旗县级人民政府", .strengthen, "治理货物运输车辆超限超载工作信息化建设和运用"⟩
theorem rule_bdf1d6c99213_6 (e : Evidence) :
    review check_bdf1d6c99213_6 e = .missing ↔ gap check_bdf1d6c99213_6 e :=
  gap_iff check_bdf1d6c99213_6 e
example : tests check_bdf1d6c99213_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
