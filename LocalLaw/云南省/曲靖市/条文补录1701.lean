import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《曲靖市严重精神障碍患者救助保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b458fd2e004c2
原文节选
第十一条（节选）　市、县（市、区）有关部门和组织应当开展心理健康和精神卫生方面的政策、法律法规宣传教育；
开展活动
-/
def check_4941c8b91a10_11 : Rule := ⟨"市、县（市、区）有关部门和组织", .conduct, "心理健康和精神卫生方面的政策、法律法规宣传教育"⟩
theorem rule_4941c8b91a10_11 (e : Evidence) :
    review check_4941c8b91a10_11 e = .missing ↔ gap check_4941c8b91a10_11 e :=
  gap_iff check_4941c8b91a10_11 e
example : tests check_4941c8b91a10_11 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第八十条（节选）　市人大常委会应当加强地方立法宣传工作，
加强工作
-/
def check_79d7e9ae22cb_80 : Rule := ⟨"市人大常委会", .strengthen, "地方立法宣传工作"⟩
theorem rule_79d7e9ae22cb_80 (e : Evidence) :
    review check_79d7e9ae22cb_80 e = .missing ↔ gap check_79d7e9ae22cb_80 e :=
  gap_iff check_79d7e9ae22cb_80 e
example : tests check_79d7e9ae22cb_80 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第八十一条（节选）　市人大常委会应当加强立法工作队伍建设，
加强工作
-/
def check_79d7e9ae22cb_81 : Rule := ⟨"市人大常委会", .strengthen, "立法工作队伍建设"⟩
theorem rule_79d7e9ae22cb_81 (e : Evidence) :
    review check_79d7e9ae22cb_81 e = .missing ↔ gap check_79d7e9ae22cb_81 e :=
  gap_iff check_79d7e9ae22cb_81 e
example : tests check_79d7e9ae22cb_81 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《曲靖市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0595782a1587
原文节选
第三十四条（节选）　市、县（市、区）人民政府应当加强中医药康养示范园、中医治未病中心、中医康养小镇等康养项目建设，
加强工作
-/
def check_05e5cb713eb2_34 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "中医药康养示范园、中医治未病中心、中医康养小镇等康养项目建设"⟩
theorem rule_05e5cb713eb2_34 (e : Evidence) :
    review check_05e5cb713eb2_34 e = .missing ↔ gap check_05e5cb713eb2_34 e :=
  gap_iff check_05e5cb713eb2_34 e
example : tests check_05e5cb713eb2_34 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《曲靖市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea52cb4f77e96
原文节选
第三十四条（节选）　人民政府及其部门、人民法院、人民检察院、仲裁机构、公证机构、调解组织应当加强协调配合，
加强工作
-/
def check_4a84919ae7a7_34 : Rule := ⟨"人民政府及其部门、人民法院、人民检察院、仲裁机构、公证机构、调解组织", .strengthen, "协调配合"⟩
theorem rule_4a84919ae7a7_34 (e : Evidence) :
    review check_4a84919ae7a7_34 e = .missing ↔ gap check_4a84919ae7a7_34 e :=
  gap_iff check_4a84919ae7a7_34 e
example : tests check_4a84919ae7a7_34 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《曲靖市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12df3eefc522f
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当加强红色资源保护利用的人才队伍建设，
加强工作
-/
def check_aa0101900a5b_28 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "红色资源保护利用的人才队伍建设"⟩
theorem rule_aa0101900a5b_28 (e : Evidence) :
    review check_aa0101900a5b_28 e = .missing ↔ gap check_aa0101900a5b_28 e :=
  gap_iff check_aa0101900a5b_28 e
example : tests check_aa0101900a5b_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《曲靖市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c222eeb900a1
原文节选
第十三条（节选）　市、县（市、区）人民政府应当组织生态环境等有关主管部门按照国家现行规范和技术标准提出集中式饮用水水源保护区划定方案，
组织活动
-/
def check_d30f74bd1776_13 : Rule := ⟨"市、县（市、区）人民政府", .organize, "生态环境等有关主管部门按照国家现行规范和技术标准提出集中式饮用水水源保护区划定方案"⟩
theorem rule_d30f74bd1776_13 (e : Evidence) :
    review check_d30f74bd1776_13 e = .missing ↔ gap check_d30f74bd1776_13 e :=
  gap_iff check_d30f74bd1776_13 e
example : tests check_d30f74bd1776_13 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
