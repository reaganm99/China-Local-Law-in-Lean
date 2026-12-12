import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《林芝市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804a72a4a52b03
原文节选
第十条（节选）　市、县（区）人民政府应当对在市容和环境卫生管理工作中做出突出贡献的单位和个人给予表彰、奖励。
层级履行核对
-/
def check_c6fdfacb15a4_10 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "对在市容和环境卫生管理工作中做出突出贡献的单位和个人给予表彰、奖励"⟩
theorem rule_c6fdfacb15a4_10 (e : Evidence) :
    review check_c6fdfacb15a4_10 e = .differentLevel ↔
    (e check_c6fdfacb15a4_10).area = .yes ∧ ∃ k, (e check_c6fdfacb15a4_10).category = some k ∧
      k ∉ check_c6fdfacb15a4_10.named := other_level_iff check_c6fdfacb15a4_10 e
example : tests check_c6fdfacb15a4_10 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《林芝市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804a72a4a52b03
原文节选
第三十条（节选）　市、县（区）人民政府应当依法治理建成区流浪犬、猫等流浪动物。
层级履行核对
-/
def check_c6fdfacb15a4_30 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "依法治理建成区流浪犬、猫等流浪动物"⟩
theorem rule_c6fdfacb15a4_30 (e : Evidence) :
    review check_c6fdfacb15a4_30 e = .differentLevel ↔
    (e check_c6fdfacb15a4_30).area = .yes ∧ ∃ k, (e check_c6fdfacb15a4_30).category = some k ∧
      k ∉ check_c6fdfacb15a4_30.named := other_level_iff check_c6fdfacb15a4_30 e
example : tests check_c6fdfacb15a4_30 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《林芝市生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709f938299328e
原文节选
第二十一条（节选）　市、县（区）人民政府林业和草原主管部门应当探索建立生态公益林监测体系，并依据监测结果掌握辖区内生态公益林资源与生态状况的动态变化趋势，开展森林生态服务功能评价，定期向社会公告生态公益林资源与生态状况。
层级履行核对
-/
def check_f5e18b26812c_21 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "林业和草原主管部门"), false, .duty, "探索建立生态公益林监测体系，并依据监测结果掌握辖区内生态公益林资源与生态状况的动态变化趋势，开展森林生态服务功能评价，定期向社会公告生态公益林资源与生态状况"⟩
theorem rule_f5e18b26812c_21 (e : Evidence) :
    review check_f5e18b26812c_21 e = .differentLevel ↔
    (e check_f5e18b26812c_21).area = .yes ∧ ∃ k, (e check_f5e18b26812c_21).category = some k ∧
      k ∉ check_f5e18b26812c_21.named := other_level_iff check_f5e18b26812c_21 e
example : tests check_f5e18b26812c_21 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《林芝市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8502a6a53258
原文节选
第十八条（节选）　市、县（市、区）人民政府应当对列入红色文化资源名录的遗址、旧址、纪念设施或者场所设置保护标志。
层级履行核对
-/
def check_baf2b0814e43_18 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对列入红色文化资源名录的遗址、旧址、纪念设施或者场所设置保护标志"⟩
theorem rule_baf2b0814e43_18 (e : Evidence) :
    review check_baf2b0814e43_18 e = .differentLevel ↔
    (e check_baf2b0814e43_18).area = .yes ∧ ∃ k, (e check_baf2b0814e43_18).category = some k ∧
      k ∉ check_baf2b0814e43_18.named := other_level_iff check_baf2b0814e43_18 e
example : tests check_baf2b0814e43_18 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
