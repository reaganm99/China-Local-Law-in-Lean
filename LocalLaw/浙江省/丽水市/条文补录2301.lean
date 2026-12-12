import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《丽水市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01eeb07553c4
原文节选
第三十二条（节选）　县（市、区）住房和城乡建设主管部门应当会同乡（镇）人民政府、街道办事处督促指导村民委员会建立健全传统村落保护责任清单和相关档案移交机制，明确并公示保护对象等级、保护事项和保护责任人等。
并列行为核对
-/
def check_7902e4e621f0_32 : Rule := ⟨"县（市、区）住房和城乡建设主管部门", "会同乡（镇）人民政府、街道办事处督促指导村民委员会建立健全传统村落保护责任清单和相关档案移交机制，明确", .none, "公示保护对象等级、保护事项和保护责任人等"⟩
theorem rule_7902e4e621f0_32 (e : Evidence) :
    review check_7902e4e621f0_32 e = .met ↔ fulfilled check_7902e4e621f0_32 e :=
  met_iff check_7902e4e621f0_32 e
example : tests check_7902e4e621f0_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《丽水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdabead5a4c85
原文节选
第三十三条（节选）　前期物业管理期间，物业服务人退出物业管理区域的，应当于退出物业管理区域三个月前在物业管理区域内显著位置向全体业主公告，并书面告知街道办事处、乡（镇）人民政府和居（村）民委员会。
并列方式核对
-/
def check_515ba591fc22_33 : Rule := ⟨"前期物业管理期间，物业服务人退出物业管理区域的，", "于退出物业管理区域三个月前在物业管理区域内显著位置向全体业主公告", .form "书面", "告知街道办事处、乡（镇）人民政府和居（村）民委员会"⟩
theorem rule_515ba591fc22_33 (e : Evidence) :
    review check_515ba591fc22_33 e = .met ↔ fulfilled check_515ba591fc22_33 e :=
  met_iff check_515ba591fc22_33 e
example : tests check_515ba591fc22_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .detailMissing,
     .pending, .outside, .pending, .pending] := by rfl

/- 《丽水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdabead5a4c85
原文节选
第五十条（节选）　共有物业经营收益应当单独分类列账、独立核算，每年三月底前公示上一年度物业经营收益的收支情况，并接受业主监督。
并列行为核对
-/
def check_515ba591fc22_50 : Rule := ⟨"共有物业经营收益", "单独分类列账、独立核算，每年三月底前公示上一年度物业经营收益的收支情况", .none, "接受业主监督"⟩
theorem rule_515ba591fc22_50 (e : Evidence) :
    review check_515ba591fc22_50 e = .met ↔ fulfilled check_515ba591fc22_50 e :=
  met_iff check_515ba591fc22_50 e
example : tests check_515ba591fc22_50 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《丽水市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdaba5b804c14
原文节选
第二十四条（节选）　受委托的电梯检验检测机构应当依照法律、法规开展安全评估，对评估结论的准确性、真实性、公正性负责，并将评估报告报送电梯所在地市场监督管理部门。
并列行为核对
-/
def check_3a127ea42977_24 : Rule := ⟨"受委托的电梯检验检测机构", "依照法律、法规开展安全评估，对评估结论的准确性、真实性、公正性负责", .none, "将评估报告报送电梯所在地市场监督管理部门"⟩
theorem rule_3a127ea42977_24 (e : Evidence) :
    review check_3a127ea42977_24 e = .met ↔ fulfilled check_3a127ea42977_24 e :=
  met_iff check_3a127ea42977_24 e
example : tests check_3a127ea42977_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《丽水市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215bc43292090
原文节选
第十一条（节选）　用水区的市、县（市、区）人民政府应当在本级财政预算中安排资金，并通过社会和市场等渠道筹集资金，
并列行为核对
-/
def check_e73df4ca2105_11 : Rule := ⟨"用水区的市、县（市、区）人民政府", "在本级财政预算中安排资金", .none, "通过社会和市场等渠道筹集资金"⟩
theorem rule_e73df4ca2105_11 (e : Evidence) :
    review check_e73df4ca2105_11 e = .met ↔ fulfilled check_e73df4ca2105_11 e :=
  met_iff check_e73df4ca2105_11 e
example : tests check_e73df4ca2105_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《丽水市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215bc43292090
原文节选
第十五条（节选）　日供水量不足二百吨的农村饮用水水源，乡（镇）人民政府、街道办事处应当督促和指导所在地村（居）民委员会制订保护饮用水水源的村规民约、居民公约，明确保护范围，并设立警示标志。
并列行为核对
-/
def check_e73df4ca2105_15 : Rule := ⟨"日供水量不足二百吨的农村饮用水水源，乡（镇）人民政府、街道办事处", "督促和指导所在地村（居）民委员会制订保护饮用水水源的村规民约、居民公约，明确保护范围", .none, "设立警示标志"⟩
theorem rule_e73df4ca2105_15 (e : Evidence) :
    review check_e73df4ca2105_15 e = .met ↔ fulfilled check_e73df4ca2105_15 e :=
  met_iff check_e73df4ca2105_15 e
example : tests check_e73df4ca2105_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
