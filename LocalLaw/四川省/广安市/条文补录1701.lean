import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文节选
第十七条（节选）　常务委员会法制工作机构应当组织召开论证会，
组织活动
-/
def check_a86f31bf00d7_17 : Rule := ⟨"常务委员会法制工作机构", .organize, "召开论证会"⟩
theorem rule_a86f31bf00d7_17 (e : Evidence) :
    review check_a86f31bf00d7_17 e = .missing ↔ gap check_a86f31bf00d7_17 e :=
  gap_iff check_a86f31bf00d7_17 e
example : tests check_a86f31bf00d7_17 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文节选
第六十一条（节选）　专门委员会、常务委员会办事工作机构应当加强立法宣传工作，
加强工作
-/
def check_a86f31bf00d7_61 : Rule := ⟨"专门委员会、常务委员会办事工作机构", .strengthen, "立法宣传工作"⟩
theorem rule_a86f31bf00d7_61 (e : Evidence) :
    review check_a86f31bf00d7_61 e = .missing ↔ gap check_a86f31bf00d7_61 e :=
  gap_iff check_a86f31bf00d7_61 e
example : tests check_a86f31bf00d7_61 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广安市公共餐具饮具消毒管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643bdbe93385
原文节选
第十八条（节选）　集中用餐单位的行政主管部门应当加强公共餐具、饮具卫生安全教育和管理，
加强工作
-/
def check_b074ccfd5f01_18 : Rule := ⟨"集中用餐单位的行政主管部门", .strengthen, "公共餐具、饮具卫生安全教育和管理"⟩
theorem rule_b074ccfd5f01_18 (e : Evidence) :
    review check_b074ccfd5f01_18 e = .missing ↔ gap check_b074ccfd5f01_18 e :=
  gap_iff check_b074ccfd5f01_18 e
example : tests check_b074ccfd5f01_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cd4c76e3919
原文节选
第二十八条（节选）　市、县级人民政府公安、交通、文化、教育、城市管理、市场监管、生态环境、卫生健康等行政执法部门应当加强对不文明行为的日常检查，
加强工作
-/
def check_f7999c9f8478_28 : Rule := ⟨"市、县级人民政府公安、交通、文化、教育、城市管理、市场监管、生态环境、卫生健康等行政执法部门", .strengthen, "对不文明行为的日常检查"⟩
theorem rule_f7999c9f8478_28 (e : Evidence) :
    review check_f7999c9f8478_28 e = .missing ↔ gap check_f7999c9f8478_28 e :=
  gap_iff check_f7999c9f8478_28 e
example : tests check_f7999c9f8478_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广安市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194064b66241e79
原文节选
第二十一条（节选）　市、县（市、区）人民政府及相关部门应当加强红色精神资源的收集、整理、传承、传播，
加强工作
-/
def check_f9e301db3516_21 : Rule := ⟨"市、县（市、区）人民政府及相关部门", .strengthen, "红色精神资源的收集、整理、传承、传播"⟩
theorem rule_f9e301db3516_21 (e : Evidence) :
    review check_f9e301db3516_21 e = .missing ↔ gap check_f9e301db3516_21 e :=
  gap_iff check_f9e301db3516_21 e
example : tests check_f9e301db3516_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广安市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194064b66241e79
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当加强对邓小平故居、邓小平青少年时代活动旧址等红色资源的保护、管理和传承，
加强工作
-/
def check_f9e301db3516_23 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对邓小平故居、邓小平青少年时代活动旧址等红色资源的保护、管理和传承"⟩
theorem rule_f9e301db3516_23 (e : Evidence) :
    review check_f9e301db3516_23 e = .missing ↔ gap check_f9e301db3516_23 e :=
  gap_iff check_f9e301db3516_23 e
example : tests check_f9e301db3516_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广安市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194064b66241e79
原文节选
第三十条（节选）　市、县（市、区）人民政府文化和旅游主管部门应当加强红色旅游的跨区域合作，
加强工作
-/
def check_f9e301db3516_30 : Rule := ⟨"市、县（市、区）人民政府文化和旅游主管部门", .strengthen, "红色旅游的跨区域合作"⟩
theorem rule_f9e301db3516_30 (e : Evidence) :
    review check_f9e301db3516_30 e = .missing ↔ gap check_f9e301db3516_30 e :=
  gap_iff check_f9e301db3516_30 e
example : tests check_f9e301db3516_30 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广安市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194064b66241e79
原文节选
第三十二条（节选）　市、县（市、区）人民政府及其相关部门应当加强对红色资源保护传承情况的监督检查，
加强工作
-/
def check_f9e301db3516_32 : Rule := ⟨"市、县（市、区）人民政府及其相关部门", .strengthen, "对红色资源保护传承情况的监督检查"⟩
theorem rule_f9e301db3516_32 (e : Evidence) :
    review check_f9e301db3516_32 e = .missing ↔ gap check_f9e301db3516_32 e :=
  gap_iff check_f9e301db3516_32 e
example : tests check_f9e301db3516_32 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
