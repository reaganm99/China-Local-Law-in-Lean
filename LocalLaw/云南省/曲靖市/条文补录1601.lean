import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《曲靖市严重精神障碍患者救助保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b458fd2e004c2
原文节选
第四条（节选）　市、县（市、区）人民政府组织领导本行政区域内的严重精神障碍患者救助保障工作，应当将严重精神障碍患者救助保障工作经费纳入预算，
纳入或列入事项
-/
def check_4941c8b91a10_4 : Rule := ⟨.includeIn "预算", "市、县（市、区）人民政府组织领导本行政区域内的严重精神障碍患者救助保障工作，", "严重精神障碍患者救助保障工作经费"⟩
theorem rule_4941c8b91a10_4 (e : Evidence) :
    review check_4941c8b91a10_4 e = .missing ↔ gap check_4941c8b91a10_4 e :=
  gap_iff check_4941c8b91a10_4 e
example : tests check_4941c8b91a10_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《曲靖市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0595782a1587
原文节选
第四条（节选）　市、县（市、区）人民政府应当将养老服务工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_05e5cb713eb2_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "养老服务工作"⟩
theorem rule_05e5cb713eb2_4 (e : Evidence) :
    review check_05e5cb713eb2_4 e = .missing ↔ gap check_05e5cb713eb2_4 e :=
  gap_iff check_05e5cb713eb2_4 e
example : tests check_05e5cb713eb2_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《曲靖市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0595782a1587
原文节选
第十七条（节选）　乡（镇）人民政府、街道办事处应当建立健全巡访制度，
建立与健全事项
-/
def check_05e5cb713eb2_17 : Rule := ⟨.both, "乡（镇）人民政府、街道办事处", "巡访制度"⟩
theorem rule_05e5cb713eb2_17 (e : Evidence) :
    review check_05e5cb713eb2_17 e = .missing ↔ gap check_05e5cb713eb2_17 e :=
  gap_iff check_05e5cb713eb2_17 e
example : tests check_05e5cb713eb2_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《曲靖市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0595782a1587
原文节选
第三十条（节选）　基层医疗卫生机构应当建立家庭医生签约服务机制，
建立或设立事项
-/
def check_05e5cb713eb2_30 : Rule := ⟨.establish, "基层医疗卫生机构", "家庭医生签约服务机制"⟩
theorem rule_05e5cb713eb2_30 (e : Evidence) :
    review check_05e5cb713eb2_30 e = .missing ↔ gap check_05e5cb713eb2_30 e :=
  gap_iff check_05e5cb713eb2_30 e
example : tests check_05e5cb713eb2_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《曲靖市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0595782a1587
原文节选
第三十八条（节选）　市、县（市、区）人民政府应当建立智慧养老服务平台，
建立或设立事项
-/
def check_05e5cb713eb2_38 : Rule := ⟨.establish, "市、县（市、区）人民政府", "智慧养老服务平台"⟩
theorem rule_05e5cb713eb2_38 (e : Evidence) :
    review check_05e5cb713eb2_38 e = .missing ↔ gap check_05e5cb713eb2_38 e :=
  gap_iff check_05e5cb713eb2_38 e
example : tests check_05e5cb713eb2_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《曲靖市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182a100f90182b57c693c6e1e
原文节选
第六条（节选）　市、县（市、区）、乡镇（街道）应当建立健全网格化服务管理组织协调机制，
建立与健全事项
-/
def check_618d67787c0f_6 : Rule := ⟨.both, "市、县（市、区）、乡镇（街道）", "网格化服务管理组织协调机制"⟩
theorem rule_618d67787c0f_6 (e : Evidence) :
    review check_618d67787c0f_6 e = .missing ↔ gap check_618d67787c0f_6 e :=
  gap_iff check_618d67787c0f_6 e
example : tests check_618d67787c0f_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《曲靖市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad35154e1505
原文节选
第十四条（节选）　城市综合管理部门应当建立和完善日常巡查机制，
建立与健全事项
-/
def check_41f9608dc501_14 : Rule := ⟨.both, "城市综合管理部门", "日常巡查机制"⟩
theorem rule_41f9608dc501_14 (e : Evidence) :
    review check_41f9608dc501_14 e = .missing ↔ gap check_41f9608dc501_14 e :=
  gap_iff check_41f9608dc501_14 e
example : tests check_41f9608dc501_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《曲靖市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad35154e1505
原文节选
第三十三条（节选）　市、县（市、区）人民政府应当建立数字化城市管理平台，
建立或设立事项
-/
def check_41f9608dc501_33 : Rule := ⟨.establish, "市、县（市、区）人民政府", "数字化城市管理平台"⟩
theorem rule_41f9608dc501_33 (e : Evidence) :
    review check_41f9608dc501_33 e = .missing ↔ gap check_41f9608dc501_33 e :=
  gap_iff check_41f9608dc501_33 e
example : tests check_41f9608dc501_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《曲靖市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea52cb4f77e96
原文节选
第五条（节选）　市、县（市、区）应当建立多元化解纠纷工作部门联席会议制度，
建立或设立事项
-/
def check_4a84919ae7a7_5 : Rule := ⟨.establish, "市、县（市、区）", "多元化解纠纷工作部门联席会议制度"⟩
theorem rule_4a84919ae7a7_5 (e : Evidence) :
    review check_4a84919ae7a7_5 e = .missing ↔ gap check_4a84919ae7a7_5 e :=
  gap_iff check_4a84919ae7a7_5 e
example : tests check_4a84919ae7a7_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《曲靖市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea52cb4f77e96
原文节选
第十四条（节选）　市、县（市、区）应当设立医患、消费、物业、交通事故、知识产权、农村土地承包经营权、林权、劳动人事等纠纷的专业人民调解委员会，
建立或设立事项
-/
def check_4a84919ae7a7_14 : Rule := ⟨.establish, "市、县（市、区）", "医患、消费、物业、交通事故、知识产权、农村土地承包经营权、林权、劳动人事等纠纷的专业人民调解委员会"⟩
theorem rule_4a84919ae7a7_14 (e : Evidence) :
    review check_4a84919ae7a7_14 e = .missing ↔ gap check_4a84919ae7a7_14 e :=
  gap_iff check_4a84919ae7a7_14 e
example : tests check_4a84919ae7a7_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《曲靖市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea52cb4f77e96
原文节选
第四十六条（节选）　市、县（市、区）人民政府应当将多元化解纠纷工作经费依法纳入预算。
纳入或列入事项
-/
def check_4a84919ae7a7_46 : Rule := ⟨.includeIn "预算", "市、县（市、区）人民政府", "多元化解纠纷工作经费依法"⟩
theorem rule_4a84919ae7a7_46 (e : Evidence) :
    review check_4a84919ae7a7_46 e = .missing ↔ gap check_4a84919ae7a7_46 e :=
  gap_iff check_4a84919ae7a7_46 e
example : tests check_4a84919ae7a7_46 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《曲靖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ab68adb3448
原文节选
第五条（节选）　市、县（市、区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_d9f392250866_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "文明行为促进工作"⟩
theorem rule_d9f392250866_5 (e : Evidence) :
    review check_d9f392250866_5 e = .missing ↔ gap check_d9f392250866_5 e :=
  gap_iff check_d9f392250866_5 e
example : tests check_d9f392250866_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《曲靖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ab68adb3448
原文节选
第八条（节选）　市、县（市、区）人民政府及其有关部门应当建立文明行为记录、礼遇帮扶制度。
建立或设立事项
-/
def check_d9f392250866_8 : Rule := ⟨.establish, "市、县（市、区）人民政府及其有关部门", "文明行为记录、礼遇帮扶制度"⟩
theorem rule_d9f392250866_8 (e : Evidence) :
    review check_d9f392250866_8 e = .missing ↔ gap check_d9f392250866_8 e :=
  gap_iff check_d9f392250866_8 e
example : tests check_d9f392250866_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《曲靖市河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f113196329e2
原文节选
第五条（节选）　市、县（市、区）人民政府应当将河湖岸线保护管理纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_619024c77c1d_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "河湖岸线保护管理"⟩
theorem rule_619024c77c1d_5 (e : Evidence) :
    review check_619024c77c1d_5 e = .missing ↔ gap check_619024c77c1d_5 e :=
  gap_iff check_619024c77c1d_5 e
example : tests check_619024c77c1d_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《曲靖市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12df3eefc522f
原文节选
第五条（节选）　市、县（市、区）人民政府负责本辖区红色资源保护利用工作，应当将红色资源保护利用经费列入本级财政预算。
纳入或列入事项
-/
def check_aa0101900a5b_5 : Rule := ⟨.includeIn "本级财政预算", "市、县（市、区）人民政府负责本辖区红色资源保护利用工作，", "红色资源保护利用经费"⟩
theorem rule_aa0101900a5b_5 (e : Evidence) :
    review check_aa0101900a5b_5 e = .missing ↔ gap check_aa0101900a5b_5 e :=
  gap_iff check_aa0101900a5b_5 e
example : tests check_aa0101900a5b_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《曲靖市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12df3eefc522f
原文节选
第十条（节选）　市、县（市、区）应当建立红色资源名录制度。
建立或设立事项
-/
def check_aa0101900a5b_10 : Rule := ⟨.establish, "市、县（市、区）", "红色资源名录制度"⟩
theorem rule_aa0101900a5b_10 (e : Evidence) :
    review check_aa0101900a5b_10 e = .missing ↔ gap check_aa0101900a5b_10 e :=
  gap_iff check_aa0101900a5b_10 e
example : tests check_aa0101900a5b_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《曲靖市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12df3eefc522f
原文节选
第二十六条（节选）　行政学院、社会主义学院等干部培训院校应当将红色主题教育纳入教学课程，
纳入或列入事项
-/
def check_aa0101900a5b_26 : Rule := ⟨.includeIn "教学课程", "行政学院、社会主义学院等干部培训院校", "红色主题教育"⟩
theorem rule_aa0101900a5b_26 (e : Evidence) :
    review check_aa0101900a5b_26 e = .missing ↔ gap check_aa0101900a5b_26 e :=
  gap_iff check_aa0101900a5b_26 e
example : tests check_aa0101900a5b_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《曲靖市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c222eeb900a1
原文节选
第二十三条（节选）　集中式饮用水水源保护区内的企事业单位，应当制定水污染事故的应急方案，
制定文件
-/
def check_d30f74bd1776_23 : Rule := ⟨.formulate, "集中式饮用水水源保护区内的企事业单位，", "水污染事故的应急方案"⟩
theorem rule_d30f74bd1776_23 (e : Evidence) :
    review check_d30f74bd1776_23 e = .missing ↔ gap check_d30f74bd1776_23 e :=
  gap_iff check_d30f74bd1776_23 e
example : tests check_d30f74bd1776_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《曲靖市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c222eeb900a1
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当建立跨行政区域的集中式饮用水水源地保护联防联控机制，
建立或设立事项
-/
def check_d30f74bd1776_24 : Rule := ⟨.establish, "市、县（市、区）人民政府", "跨行政区域的集中式饮用水水源地保护联防联控机制"⟩
theorem rule_d30f74bd1776_24 (e : Evidence) :
    review check_d30f74bd1776_24 e = .missing ↔ gap check_d30f74bd1776_24 e :=
  gap_iff check_d30f74bd1776_24 e
example : tests check_d30f74bd1776_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
