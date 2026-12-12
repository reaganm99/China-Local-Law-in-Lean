import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《武威市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a685096474400
原文节选
第十一条（节选）　市、县（区）人民政府应当对在城市绿化建设、管理和科研工作中成绩显著的单位和个人给予表彰和奖励。
层级履行核对
-/
def check_4ab6886f219c_11 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "对在城市绿化建设、管理和科研工作中成绩显著的单位和个人给予表彰和奖励"⟩
theorem rule_4ab6886f219c_11 (e : Evidence) :
    review check_4ab6886f219c_11 e = .differentLevel ↔
    (e check_4ab6886f219c_11).area = .yes ∧ ∃ k, (e check_4ab6886f219c_11).category = some k ∧
      k ∉ check_4ab6886f219c_11.named := other_level_iff check_4ab6886f219c_11 e
example : tests check_4ab6886f219c_11 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《武威市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a066992d3f2947
原文节选
第二十四条（节选）　市、县（区）人民政府应当加强散煤的管理，禁止销售不符合散煤质量标准的煤炭，制定具体的奖励或者补贴政策，鼓励居民燃用优质煤炭和洁净型煤，推广节能环保型炉灶。
层级履行核对
-/
def check_ded606e038a1_24 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "加强散煤的管理，禁止销售不符合散煤质量标准的煤炭，制定具体的奖励或者补贴政策，鼓励居民燃用优质煤炭和洁净型煤，推广节能环保型炉灶"⟩
theorem rule_ded606e038a1_24 (e : Evidence) :
    review check_ded606e038a1_24 e = .differentLevel ↔
    (e check_ded606e038a1_24).area = .yes ∧ ∃ k, (e check_ded606e038a1_24).category = some k ∧
      k ∉ check_ded606e038a1_24.named := other_level_iff check_ded606e038a1_24 e
example : tests check_ded606e038a1_24 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《武威市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a066992d3f2947
原文节选
第四十三条（节选）　市、县（区）人民政府应当加强并改善交通管理，完善交通设施，优化信号调配，推进交通智能化建设，提高城市路网通行效率，减少机动车因怠速或者低速行驶造成的大气污染物排放量。
层级履行核对
-/
def check_ded606e038a1_43 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "加强并改善交通管理，完善交通设施，优化信号调配，推进交通智能化建设，提高城市路网通行效率，减少机动车因怠速或者低速行驶造成的大气污染物排放量"⟩
theorem rule_ded606e038a1_43 (e : Evidence) :
    review check_ded606e038a1_43 e = .differentLevel ↔
    (e check_ded606e038a1_43).area = .yes ∧ ∃ k, (e check_ded606e038a1_43).category = some k ∧
      k ∉ check_ded606e038a1_43.named := other_level_iff check_ded606e038a1_43 e
example : tests check_ded606e038a1_43 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《武威市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a066992d3f2947
原文节选
第五十条（节选）　市、县（区）人民政府应当在确保民生取暖安全的前提下，按照清洁替代、经济适用、居民可承受的原则，综合采用各类清洁取暖方式，逐步实施城乡接合部及周边乡镇居民取暖土炕、土灶、小火炉煤改气、煤改电或者洁净煤替代等工程。
层级履行核对
-/
def check_ded606e038a1_50 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "在确保民生取暖安全的前提下，按照清洁替代、经济适用、居民可承受的原则，综合采用各类清洁取暖方式，逐步实施城乡接合部及周边乡镇居民取暖土炕、土灶、小火炉煤改气、煤改电或者洁净煤替代等工程"⟩
theorem rule_ded606e038a1_50 (e : Evidence) :
    review check_ded606e038a1_50 e = .differentLevel ↔
    (e check_ded606e038a1_50).area = .yes ∧ ∃ k, (e check_ded606e038a1_50).category = some k ∧
      k ∉ check_ded606e038a1_50.named := other_level_iff check_ded606e038a1_50 e
example : tests check_ded606e038a1_50 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《武威市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06696b6d419c5
原文节选
第二十条（节选）　市、县（区）人民政府林业草原行政主管部门应当按照草原保护建设利用规划和防沙治沙规划开展草原治理，保护草原植被，防止草原退化、沙化、盐碱化。
层级履行核对
-/
def check_39c0eee88c4c_20 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "林业草原行政主管部门"), false, .duty, "按照草原保护建设利用规划和防沙治沙规划开展草原治理，保护草原植被，防止草原退化、沙化、盐碱化"⟩
theorem rule_39c0eee88c4c_20 (e : Evidence) :
    review check_39c0eee88c4c_20 e = .differentLevel ↔
    (e check_39c0eee88c4c_20).area = .yes ∧ ∃ k, (e check_39c0eee88c4c_20).category = some k ∧
      k ∉ check_39c0eee88c4c_20.named := other_level_iff check_39c0eee88c4c_20 e
example : tests check_39c0eee88c4c_20 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《武威市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06696b6d419c5
原文节选
第二十五条（节选）　市、县（区）人民政府林业草原行政主管部门应当对沙化土地治理责任落实情况进行监督检查。
层级履行核对
-/
def check_39c0eee88c4c_25 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "林业草原行政主管部门"), false, .duty, "对沙化土地治理责任落实情况进行监督检查"⟩
theorem rule_39c0eee88c4c_25 (e : Evidence) :
    review check_39c0eee88c4c_25 e = .differentLevel ↔
    (e check_39c0eee88c4c_25).area = .yes ∧ ∃ k, (e check_39c0eee88c4c_25).category = some k ∧
      k ∉ check_39c0eee88c4c_25.named := other_level_iff check_39c0eee88c4c_25 e
example : tests check_39c0eee88c4c_25 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《武威市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06696b6d419c5
原文节选
第二十六条（节选）　市、县（区）人民政府应当对严重沙化耕地有计划地实施退耕还林还草。
层级履行核对
-/
def check_39c0eee88c4c_26 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "对严重沙化耕地有计划地实施退耕还林还草"⟩
theorem rule_39c0eee88c4c_26 (e : Evidence) :
    review check_39c0eee88c4c_26 e = .differentLevel ↔
    (e check_39c0eee88c4c_26).area = .yes ∧ ∃ k, (e check_39c0eee88c4c_26).category = some k ∧
      k ∉ check_39c0eee88c4c_26.named := other_level_iff check_39c0eee88c4c_26 e
example : tests check_39c0eee88c4c_26 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《武威市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06696b6d419c5
原文节选
第三十一条（节选）　市、县（区）人民政府应当在坚持生态保护优先的基础上，鼓励、支持单位和个人在适宜开发的沙化土地上合理开发土地资源，发展沙生特色种植业、沙区养殖业、加工业、旅游业、新能源产业和其他沙产业。
层级履行核对
-/
def check_39c0eee88c4c_31 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "在坚持生态保护优先的基础上，鼓励、支持单位和个人在适宜开发的沙化土地上合理开发土地资源，发展沙生特色种植业、沙区养殖业、加工业、旅游业、新能源产业和其他沙产业"⟩
theorem rule_39c0eee88c4c_31 (e : Evidence) :
    review check_39c0eee88c4c_31 e = .differentLevel ↔
    (e check_39c0eee88c4c_31).area = .yes ∧ ∃ k, (e check_39c0eee88c4c_31).category = some k ∧
      k ∉ check_39c0eee88c4c_31.named := other_level_iff check_39c0eee88c4c_31 e
example : tests check_39c0eee88c4c_31 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《武威市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06696b6d419c5
原文节选
第三十二条（节选）　市、县（区）人民政府应当在本级财政预算中安排防沙治沙工程和后期管护资金，用于本级人民政府确定的防沙治沙工程和后期管护，并有计划增加防沙治沙资金投入。
层级履行核对
-/
def check_39c0eee88c4c_32 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "在本级财政预算中安排防沙治沙工程和后期管护资金，用于本级人民政府确定的防沙治沙工程和后期管护，并有计划增加防沙治沙资金投入"⟩
theorem rule_39c0eee88c4c_32 (e : Evidence) :
    review check_39c0eee88c4c_32 e = .differentLevel ↔
    (e check_39c0eee88c4c_32).area = .yes ∧ ∃ k, (e check_39c0eee88c4c_32).category = some k ∧
      k ∉ check_39c0eee88c4c_32.named := other_level_iff check_39c0eee88c4c_32 e
example : tests check_39c0eee88c4c_32 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《武威市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06696b6d419c5
原文节选
第三十三条（节选）　市、县（区）人民政府应当保障生态用水，对按照防沙治沙规划进行治沙造林、种草的，执行水价优惠政策。
层级履行核对
-/
def check_39c0eee88c4c_33 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "保障生态用水，对按照防沙治沙规划进行治沙造林、种草的，执行水价优惠政策"⟩
theorem rule_39c0eee88c4c_33 (e : Evidence) :
    review check_39c0eee88c4c_33 e = .differentLevel ↔
    (e check_39c0eee88c4c_33).area = .yes ∧ ∃ k, (e check_39c0eee88c4c_33).category = some k ∧
      k ∉ check_39c0eee88c4c_33.named := other_level_iff check_39c0eee88c4c_33 e
example : tests check_39c0eee88c4c_33 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
