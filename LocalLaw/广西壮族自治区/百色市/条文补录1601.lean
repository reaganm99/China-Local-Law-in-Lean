import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《百色市右江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69091de434df
原文节选
第十一条（节选）　市、流域内县（市、区）人民政府应当建立右江流域水环境保护目标责任制和考核评价制度，
建立或设立事项
-/
def check_61ffad8d2e7d_11 : Rule := ⟨.establish, "市、流域内县（市、区）人民政府", "右江流域水环境保护目标责任制和考核评价制度"⟩
theorem rule_61ffad8d2e7d_11 (e : Evidence) :
    review check_61ffad8d2e7d_11 e = .missing ↔ gap check_61ffad8d2e7d_11 e :=
  gap_iff check_61ffad8d2e7d_11 e
example : tests check_61ffad8d2e7d_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《百色市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018552d5dbc3525a
原文节选
第三条（节选）　市、县（市、区）人民政府应当将城市绿化纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_b254d3e25eaa_3 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县（市、区）人民政府", "城市绿化"⟩
theorem rule_b254d3e25eaa_3 (e : Evidence) :
    review check_b254d3e25eaa_3 e = .missing ↔ gap check_b254d3e25eaa_3 e :=
  gap_iff check_b254d3e25eaa_3 e
example : tests check_b254d3e25eaa_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《百色市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b690039a3343c
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当建立健全市容环境卫生管理信息共享机制，
建立与健全事项
-/
def check_5e148edcf900_26 : Rule := ⟨.both, "市、县（市、区）人民政府", "市容环境卫生管理信息共享机制"⟩
theorem rule_5e148edcf900_26 (e : Evidence) :
    review check_5e148edcf900_26 e = .missing ↔ gap check_5e148edcf900_26 e :=
  gap_iff check_5e148edcf900_26 e
example : tests check_5e148edcf900_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《百色市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b690039a3343c
原文节选
第二十九条（节选）　市容和环境卫生管理有关部门之间应当建立健全执法协作和执法联动机制，
建立与健全事项
-/
def check_5e148edcf900_29 : Rule := ⟨.both, "市容和环境卫生管理有关部门之间", "执法协作和执法联动机制"⟩
theorem rule_5e148edcf900_29 (e : Evidence) :
    review check_5e148edcf900_29 e = .missing ↔ gap check_5e148edcf900_29 e :=
  gap_iff check_5e148edcf900_29 e
example : tests check_5e148edcf900_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《百色市德保矮马遗传资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdc0f6000c81
原文节选
第十九条（节选）　百色市、德保县人民政府应当建立健全德保矮马宣传推广机制，
建立与健全事项
-/
def check_08596994b7e2_19 : Rule := ⟨.both, "百色市、德保县人民政府", "德保矮马宣传推广机制"⟩
theorem rule_08596994b7e2_19 (e : Evidence) :
    review check_08596994b7e2_19 e = .missing ↔ gap check_08596994b7e2_19 e :=
  gap_iff check_08596994b7e2_19 e
example : tests check_08596994b7e2_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《百色市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814814db923c57
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当制定扬尘污染防治方案，
制定文件
-/
def check_dda2eaa1bdba_21 : Rule := ⟨.formulate, "市、县（市、区）人民政府", "扬尘污染防治方案"⟩
theorem rule_dda2eaa1bdba_21 (e : Evidence) :
    review check_dda2eaa1bdba_21 e = .missing ↔ gap check_dda2eaa1bdba_21 e :=
  gap_iff check_dda2eaa1bdba_21 e
example : tests check_dda2eaa1bdba_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《百色市旧石器时代遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab2c4017a8e4fb0180419
原文节选
第七条（节选）　市、县（市、区）人民政府应当将旧石器时代遗址保护所需经费列入本级年度财政预算。
纳入或列入事项
-/
def check_751e73347d25_7 : Rule := ⟨.includeIn "本级年度财政预算", "市、县（市、区）人民政府", "旧石器时代遗址保护所需经费"⟩
theorem rule_751e73347d25_7 (e : Evidence) :
    review check_751e73347d25_7 e = .missing ↔ gap check_751e73347d25_7 e :=
  gap_iff check_751e73347d25_7 e
example : tests check_751e73347d25_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《百色市芒果产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce76d0941ad
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当将芒果产业发展资金纳入本级预算，
纳入或列入事项
-/
def check_ce0ed6dd129c_32 : Rule := ⟨.includeIn "本级预算", "市、县（市、区）人民政府", "芒果产业发展资金"⟩
theorem rule_ce0ed6dd129c_32 (e : Evidence) :
    review check_ce0ed6dd129c_32 e = .missing ↔ gap check_ce0ed6dd129c_32 e :=
  gap_iff check_ce0ed6dd129c_32 e
example : tests check_ce0ed6dd129c_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《百色市芒果产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce76d0941ad
原文节选
第三十八条（节选）　芒果产业有关行业协会应当建立健全行业规范和奖惩机制，
建立与健全事项
-/
def check_ce0ed6dd129c_38 : Rule := ⟨.both, "芒果产业有关行业协会", "行业规范和奖惩机制"⟩
theorem rule_ce0ed6dd129c_38 (e : Evidence) :
    review check_ce0ed6dd129c_38 e = .missing ↔ gap check_ce0ed6dd129c_38 e :=
  gap_iff check_ce0ed6dd129c_38 e
example : tests check_ce0ed6dd129c_38 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《百色市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32bba1631779
原文节选
第九条（节选）　市、县（市、区）人民政府应当建立本级非物质文化遗产代表性项目名录，
建立或设立事项
-/
def check_7c6bd195432b_9 : Rule := ⟨.establish, "市、县（市、区）人民政府", "本级非物质文化遗产代表性项目名录"⟩
theorem rule_7c6bd195432b_9 (e : Evidence) :
    review check_7c6bd195432b_9 e = .missing ↔ gap check_7c6bd195432b_9 e :=
  gap_iff check_7c6bd195432b_9 e
example : tests check_7c6bd195432b_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《百色市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32bba1631779
原文节选
第二十条（节选）　市、县（市、区）人民政府文化和旅游主管部门应当制定文化生态保护区专项规划，
制定文件
-/
def check_7c6bd195432b_20 : Rule := ⟨.formulate, "市、县（市、区）人民政府文化和旅游主管部门", "文化生态保护区专项规划"⟩
theorem rule_7c6bd195432b_20 (e : Evidence) :
    review check_7c6bd195432b_20 e = .missing ↔ gap check_7c6bd195432b_20 e :=
  gap_iff check_7c6bd195432b_20 e
example : tests check_7c6bd195432b_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《百色市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32bba1631779
原文节选
第二十四条（节选）　市、县（市、区）人民政府自然资源主管部门应当将具有独特地域文化特色的壮锦、绣球、铜鼓等非物质文化遗产经典性元素和标志性符号纳入城乡规划，
纳入或列入事项
-/
def check_7c6bd195432b_24 : Rule := ⟨.includeIn "城乡规划", "市、县（市、区）人民政府自然资源主管部门", "具有独特地域文化特色的壮锦、绣球、铜鼓等非物质文化遗产经典性元素和标志性符号"⟩
theorem rule_7c6bd195432b_24 (e : Evidence) :
    review check_7c6bd195432b_24 e = .missing ↔ gap check_7c6bd195432b_24 e :=
  gap_iff check_7c6bd195432b_24 e
example : tests check_7c6bd195432b_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《百色市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32bba1631779
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当建立检查制度，
建立或设立事项
-/
def check_7c6bd195432b_29 : Rule := ⟨.establish, "市、县（市、区）人民政府", "检查制度"⟩
theorem rule_7c6bd195432b_29 (e : Evidence) :
    review check_7c6bd195432b_29 e = .missing ↔ gap check_7c6bd195432b_29 e :=
  gap_iff check_7c6bd195432b_29 e
example : tests check_7c6bd195432b_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
