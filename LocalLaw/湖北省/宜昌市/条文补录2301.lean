import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《宜昌市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd30433e38
原文节选
第九条（节选）　法规案未能按时提请审议的，提案人应当向主任会议报告并说明情况。
并列行为核对
-/
def check_661ebb005e7d_9 : Rule := ⟨"法规案未能按时提请审议的，提案人", "向主任会议报告", .none, "说明情况"⟩
theorem rule_661ebb005e7d_9 (e : Evidence) :
    review check_661ebb005e7d_9 e = .met ↔ fulfilled check_661ebb005e7d_9 e :=
  met_iff check_661ebb005e7d_9 e
example : tests check_661ebb005e7d_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宜昌市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd30433e38
原文节选
第四十七条（节选）　提出法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_661ebb005e7d_47 : Rule := ⟨"提出法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_661ebb005e7d_47 (e : Evidence) :
    review check_661ebb005e7d_47 e = .met ↔ fulfilled check_661ebb005e7d_47 e :=
  met_iff check_661ebb005e7d_47 e
example : tests check_661ebb005e7d_47 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宜昌市城区建筑物外立面管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e53ff71b5
原文节选
第七条（节选）　对建筑物外立面进行装饰装修，改变建筑物外立面原有的主体色调、造型和设计风格的，应当提供设计方案，并征求市人民政府规划主管部门的意见。
并列行为核对
-/
def check_7972b8d2b3c5_7 : Rule := ⟨"对建筑物外立面进行装饰装修，改变建筑物外立面原有的主体色调、造型和设计风格的，", "提供设计方案", .none, "征求市人民政府规划主管部门的意见"⟩
theorem rule_7972b8d2b3c5_7 (e : Evidence) :
    review check_7972b8d2b3c5_7 e = .met ↔ fulfilled check_7972b8d2b3c5_7 e :=
  met_iff check_7972b8d2b3c5_7 e
example : tests check_7972b8d2b3c5_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宜昌市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93e217e10e76
原文节选
第十二条（节选）　建设项目的方案设计、初步设计、施工图设计应当设置海绵城市专篇，并纳入审查范围。
并列行为核对
-/
def check_1c53010df2f2_12 : Rule := ⟨"建设项目的方案设计、初步设计、施工图设计", "设置海绵城市专篇", .none, "纳入审查范围"⟩
theorem rule_1c53010df2f2_12 (e : Evidence) :
    review check_1c53010df2f2_12 e = .met ↔ fulfilled check_1c53010df2f2_12 e :=
  met_iff check_1c53010df2f2_12 e
example : tests check_1c53010df2f2_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宜昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb0818016812f239660173
原文节选
第十二条（节选）　登记证书应当载明电动自行车所有人的基本信息，并载明电动自行车唯一性整车编码、最高设计时速、整车质量、蓄电池标称电压、电动机额定连续输出功率、外形尺寸等车辆基本信息和技术参数。
并列行为核对
-/
def check_86e94c4effaf_12 : Rule := ⟨"登记证书", "载明电动自行车所有人的基本信息", .none, "载明电动自行车唯一性整车编码、最高设计时速、整车质量、蓄电池标称电压、电动机额定连续输出功率、外形尺寸等车辆基本信息和技术参数"⟩
theorem rule_86e94c4effaf_12 (e : Evidence) :
    review check_86e94c4effaf_12 e = .met ↔ fulfilled check_86e94c4effaf_12 e :=
  met_iff check_86e94c4effaf_12 e
example : tests check_86e94c4effaf_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宜昌市黄柏河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a032c903c81527
原文节选
第二十三条（节选）　磷矿企业等实行排污许可重点管理的企业事业单位和其他生产经营者必须按照规定安装水污染物排放自动监测设备，与市人民政府生态环境主管部门的监测设备联网，并保证监测设备正常有效运行。
并列行为核对
-/
def check_97c124674c42_23 : Rule := ⟨"磷矿企业等实行排污许可重点管理的企业事业单位和其他生产经营者", "按照规定安装水污染物排放自动监测设备，与市人民政府生态环境主管部门的监测设备联网", .none, "保证监测设备正常有效运行"⟩
theorem rule_97c124674c42_23 (e : Evidence) :
    review check_97c124674c42_23 e = .met ↔ fulfilled check_97c124674c42_23 e :=
  met_iff check_97c124674c42_23 e
example : tests check_97c124674c42_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
