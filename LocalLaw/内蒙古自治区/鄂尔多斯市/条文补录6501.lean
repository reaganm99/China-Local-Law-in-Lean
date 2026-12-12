import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《鄂尔多斯市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289e72b06bd2
原文节选
第十一条（节选）　未核定公布为文物保护单位的不可移动文物，由旗区人民政府文物行政部门作出标志说明，
明示承办与办理环节
-/
def check_d45f46b5e009_11 : Rule :=
  ⟨"未核定公布为文物保护单位的不可移动文物，", false, .department, "旗区人民政府文物行政部门", .decision, "作出标志说明"⟩
theorem rule_d45f46b5e009_11 (e : Evidence) :
    review check_d45f46b5e009_11 e = .matched ↔ confirmed check_d45f46b5e009_11 e :=
  matched_iff check_d45f46b5e009_11 e
example : tests check_d45f46b5e009_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第五十七条（节选）　地方性法规的规定需要进一步明确具体含义或者制定后出现新情况需要明确适用依据的，有关的专门委员会或者常务委员会有关工作机构研究拟订地方性法规解释草案，由常务委员会主任会议决定列入常务委员会会议议程。
明示承办与办理环节
-/
def check_9a8ce6c14dde_57 : Rule :=
  ⟨"地方性法规的规定需要进一步明确具体含义或者制定后出现新情况需要明确适用依据的，有关的专门委员会或者常务委员会有关工作机构研究拟订地方性法规解释草案，", false, .meeting, "常务委员会主任会议", .decision, "决定列入常务委员会会议议程"⟩
theorem rule_9a8ce6c14dde_57 (e : Evidence) :
    review check_9a8ce6c14dde_57 e = .matched ↔ confirmed check_9a8ce6c14dde_57 e :=
  matched_iff check_9a8ce6c14dde_57 e
example : tests check_9a8ce6c14dde_57 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《鄂尔多斯市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05722454f47b3
原文节选
第四十九条（节选）　违反本条例第四十五条第五项规定，违规搭建生产生活用房和畜禽养殖棚圈的，由苏木乡镇人民政府责令停止建设、限期改正；
明示承办与办理环节
-/
def check_1a31f5ffe9b1_49 : Rule :=
  ⟨"违反本条例第四十五条第五项规定，违规搭建生产生活用房和畜禽养殖棚圈的，", false, .government, "苏木乡镇人民政府", .order, "责令停止建设、限期改正"⟩
theorem rule_1a31f5ffe9b1_49 (e : Evidence) :
    review check_1a31f5ffe9b1_49 e = .matched ↔ confirmed check_1a31f5ffe9b1_49 e :=
  matched_iff check_1a31f5ffe9b1_49 e
example : tests check_1a31f5ffe9b1_49 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《鄂尔多斯市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a325550a52ee6
原文节选
第三十八条（节选）　本条例规定的行政处罚纳入城市管理相对集中行政处罚权的，由城市管理综合执法部门实施；
明示承办与办理环节
-/
def check_0e45be31b32d_38 : Rule :=
  ⟨"本条例规定的行政处罚纳入城市管理相对集中行政处罚权的，", false, .department, "城市管理综合执法部门", .operation, "实施"⟩
theorem rule_0e45be31b32d_38 (e : Evidence) :
    review check_0e45be31b32d_38 e = .matched ↔ confirmed check_0e45be31b32d_38 e :=
  matched_iff check_0e45be31b32d_38 e
example : tests check_0e45be31b32d_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
