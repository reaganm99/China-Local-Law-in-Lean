import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《四川攀枝花苏铁国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df04759f1d4a
原文节选
第十三条（节选）　在自然保护区内修筑设施，应当严格履行行政许可审批程序，并严格执行环境影响评价制度。
并列行为核对
-/
def check_b63c04058019_13 : Rule := ⟨"在自然保护区内修筑设施，", "严格履行行政许可审批程序", .none, "严格执行环境影响评价制度"⟩
theorem rule_b63c04058019_13 (e : Evidence) :
    review check_b63c04058019_13 e = .met ↔ fulfilled check_b63c04058019_13 e :=
  met_iff check_b63c04058019_13 e
example : tests check_b63c04058019_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《攀枝花市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823bc8665de
原文节选
第七条（节选）　市人民代表大会及其常务委员会立法工作经费应当列入财政预算，并予以保障。
并列行为核对
-/
def check_9f0735402250_7 : Rule := ⟨"市人民代表大会及其常务委员会立法工作经费", "列入财政预算", .none, "予以保障"⟩
theorem rule_9f0735402250_7 (e : Evidence) :
    review check_9f0735402250_7 e = .met ↔ fulfilled check_9f0735402250_7 e :=
  met_iff check_9f0735402250_7 e
example : tests check_9f0735402250_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《攀枝花市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823bc8665de
原文节选
第二十六条（节选）　列入市人民代表大会会议议程的地方性法规案，在交付表决前提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，
并列行为核对
-/
def check_9f0735402250_26 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，在交付表决前提案人要求撤回的，", "说明理由，经主席团同意", .none, "向大会报告"⟩
theorem rule_9f0735402250_26 (e : Evidence) :
    review check_9f0735402250_26 e = .met ↔ fulfilled check_9f0735402250_26 e :=
  met_iff check_9f0735402250_26 e
example : tests check_9f0735402250_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《攀枝花市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0423da4dd5e16
原文节选
第二十条（节选）　户外广告和招牌应当按照相关标准和规范设置，符合户外广告设置专项规划和安全等要求，并保持安全、整洁和完好。
并列行为核对
-/
def check_f6dbdcda5567_20 : Rule := ⟨"户外广告和招牌", "按照相关标准和规范设置，符合户外广告设置专项规划和安全等要求", .none, "保持安全、整洁和完好"⟩
theorem rule_f6dbdcda5567_20 (e : Evidence) :
    review check_f6dbdcda5567_20 e = .met ↔ fulfilled check_f6dbdcda5567_20 e :=
  met_iff check_f6dbdcda5567_20 e
example : tests check_f6dbdcda5567_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《攀枝花市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0423da4dd5e16
原文节选
第二十三条（节选）　乡（镇）人民政府、街道办事处应当根据实际情况设置公共信息栏，并负责日常管理；
并列行为核对
-/
def check_f6dbdcda5567_23 : Rule := ⟨"乡（镇）人民政府、街道办事处", "根据实际情况设置公共信息栏", .none, "负责日常管理"⟩
theorem rule_f6dbdcda5567_23 (e : Evidence) :
    review check_f6dbdcda5567_23 e = .met ↔ fulfilled check_f6dbdcda5567_23 e :=
  met_iff check_f6dbdcda5567_23 e
example : tests check_f6dbdcda5567_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《攀枝花市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0423da4dd5e16
原文节选
第二十五条（节选）　建设工地出入口应当进行硬化处理，并配备车辆冲洗设施及相应的泥浆沉淀和排水设施。
并列行为核对
-/
def check_f6dbdcda5567_25 : Rule := ⟨"建设工地出入口", "进行硬化处理", .none, "配备车辆冲洗设施及相应的泥浆沉淀和排水设施"⟩
theorem rule_f6dbdcda5567_25 (e : Evidence) :
    review check_f6dbdcda5567_25 e = .met ↔ fulfilled check_f6dbdcda5567_25 e :=
  met_iff check_f6dbdcda5567_25 e
example : tests check_f6dbdcda5567_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《攀枝花市森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176928d1edb2149
原文节选
第三十九条（节选）　参加火灾扑救的队伍应当按照森林草原防灭火指挥机构的统一指挥实施扑救，并做好扑救人员的安全防护等工作。
并列行为核对
-/
def check_c23d817f35af_39 : Rule := ⟨"参加火灾扑救的队伍", "按照森林草原防灭火指挥机构的统一指挥实施扑救", .none, "做好扑救人员的安全防护等工作"⟩
theorem rule_c23d817f35af_39 (e : Evidence) :
    review check_c23d817f35af_39 e = .met ↔ fulfilled check_c23d817f35af_39 e :=
  met_iff check_c23d817f35af_39 e
example : tests check_c23d817f35af_39 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
