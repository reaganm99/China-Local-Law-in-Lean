import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《西宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efc43a625b2c
原文节选
第十一条（节选）　道路运输经营许可证和道路运输证实行年审制度。
制度运行与推行核对
-/
def check_8dfa612722eb_11 : Rule :=
  ⟨"道路运输经营许可证和道路运输证", .stated, "", .operate, none, "年审制度"⟩
theorem rule_8dfa612722eb_11 (e : Evidence) :
    review check_8dfa612722eb_11 e = .matched ↔ confirmed check_8dfa612722eb_11 e :=
  matched_iff check_8dfa612722eb_11 e
example : tests check_8dfa612722eb_11 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《西宁市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443a064176cde
原文节选
第十七条（节选）　管廊实行有偿使用制度。
制度运行与推行核对
-/
def check_fc1a75d9e9cf_17 : Rule :=
  ⟨"管廊", .stated, "", .operate, none, "有偿使用制度"⟩
theorem rule_fc1a75d9e9cf_17 (e : Evidence) :
    review check_fc1a75d9e9cf_17 e = .matched ↔ confirmed check_fc1a75d9e9cf_17 e :=
  matched_iff check_fc1a75d9e9cf_17 e
example : tests check_fc1a75d9e9cf_17 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《西宁市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cda30c906293
原文节选
第十六条（节选）　商品房预售实行预售许可制度，
制度运行与推行核对
-/
def check_9fb75a0608cc_16 : Rule :=
  ⟨"商品房预售", .stated, "", .operate, none, "预售许可制度"⟩
theorem rule_9fb75a0608cc_16 (e : Evidence) :
    review check_9fb75a0608cc_16 e = .matched ↔ confirmed check_9fb75a0608cc_16 e :=
  matched_iff check_9fb75a0608cc_16 e
example : tests check_9fb75a0608cc_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《西宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cda5087c3883
原文节选
第十一条（节选）　大气污染物排放实行浓度控制和主要大气污染物排放总量控制相结合的管理制度。
制度运行与推行核对
-/
def check_28e72d5853b2_11 : Rule :=
  ⟨"大气污染物排放", .stated, "", .operate, none, "浓度控制和主要大气污染物排放总量控制相结合的管理制度"⟩
theorem rule_28e72d5853b2_11 (e : Evidence) :
    review check_28e72d5853b2_11 e = .matched ↔ confirmed check_28e72d5853b2_11 e :=
  matched_iff check_28e72d5853b2_11 e
example : tests check_28e72d5853b2_11 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《西宁市服务行业环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179d0a92aa720c4
原文节选
第十八条（节选）　服务项目实行污染物排放许可证制度。
制度运行与推行核对
-/
def check_61f8618d7f65_18 : Rule :=
  ⟨"服务项目", .stated, "", .operate, none, "污染物排放许可证制度"⟩
theorem rule_61f8618d7f65_18 (e : Evidence) :
    review check_61f8618d7f65_18 e = .matched ↔ confirmed check_61f8618d7f65_18 e :=
  matched_iff check_61f8618d7f65_18 e
example : tests check_61f8618d7f65_18 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《西宁市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e99f2e861f60
原文节选
第十三条（节选）　对地下水资源的开发利用实行统一规划、统一管理，
制度运行与推行核对
-/
def check_87d5b40165a1_13 : Rule :=
  ⟨"对地下水资源的开发利用", .stated, "", .operate, none, "统一规划、统一管理"⟩
theorem rule_87d5b40165a1_13 (e : Evidence) :
    review check_87d5b40165a1_13 e = .matched ↔ confirmed check_87d5b40165a1_13 e :=
  matched_iff check_87d5b40165a1_13 e
example : tests check_87d5b40165a1_13 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《西宁市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e99f2e861f60
原文节选
第二十二条（节选）　用水实行计量收费制度。
制度运行与推行核对
-/
def check_87d5b40165a1_22 : Rule :=
  ⟨"用水", .stated, "", .operate, none, "计量收费制度"⟩
theorem rule_87d5b40165a1_22 (e : Evidence) :
    review check_87d5b40165a1_22 e = .matched ↔ confirmed check_87d5b40165a1_22 e :=
  matched_iff check_87d5b40165a1_22 e
example : tests check_87d5b40165a1_22 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《西宁市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b59eb9a10e3
原文节选
第五条（节选）　市人民政府与周边市、州人民政府建立跨区域生态环境保护合作机制，
制度建设动作核对
-/
def check_666ea80f18bf_5 : Rule :=
  ⟨"市人民政府与周边市、州人民政府", .stated, "", .establish, none, "跨区域生态环境保护合作机制"⟩
theorem rule_666ea80f18bf_5 (e : Evidence) :
    review check_666ea80f18bf_5 e = .matched ↔ confirmed check_666ea80f18bf_5 e :=
  matched_iff check_666ea80f18bf_5 e
example : tests check_666ea80f18bf_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《西宁市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b59eb9a10e3
原文节选
第二十九条（节选）　市人民政府生态环境保护主管部门会同相关部门建立非道路移动机械信息编码登记管理制度。
制度建设动作核对
-/
def check_666ea80f18bf_29 : Rule :=
  ⟨"市人民政府生态环境保护主管部门会同相关部门", .stated, "", .establish, none, "非道路移动机械信息编码登记管理制度"⟩
theorem rule_666ea80f18bf_29 (e : Evidence) :
    review check_666ea80f18bf_29 e = .matched ↔ confirmed check_666ea80f18bf_29 e :=
  matched_iff check_666ea80f18bf_29 e
example : tests check_666ea80f18bf_29 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
