import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《十堰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a76044bc3
原文节选
第九条（节选）　法规案未能按时提请审议的，提案人应当向主任会议报告并说明情况。
并列行为核对
-/
def check_e85621a53e60_9 : Rule := ⟨"法规案未能按时提请审议的，提案人", "向主任会议报告", .none, "说明情况"⟩
theorem rule_e85621a53e60_9 (e : Evidence) :
    review check_e85621a53e60_9 e = .met ↔ fulfilled check_e85621a53e60_9 e :=
  met_iff check_e85621a53e60_9 e
example : tests check_e85621a53e60_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《十堰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a76044bc3
原文节选
第四十七条（节选）　提出法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_e85621a53e60_47 : Rule := ⟨"提出法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_e85621a53e60_47 (e : Evidence) :
    review check_e85621a53e60_47 e = .met ↔ fulfilled check_e85621a53e60_47 e :=
  met_iff check_e85621a53e60_47 e
example : tests check_e85621a53e60_47 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《十堰市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e34a72a7131
原文节选
第二十条（节选）　保护区应当标明区界，设立界标，并向社会公告。
并列公开核对
-/
def check_3641c42cccde_20 : Rule := ⟨"保护区", "标明区界，设立界标", .audience "向社会", "公告"⟩
theorem rule_3641c42cccde_20 (e : Evidence) :
    review check_3641c42cccde_20 e = .met ↔ fulfilled check_3641c42cccde_20 e :=
  met_iff check_3641c42cccde_20 e
example : tests check_3641c42cccde_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《十堰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e35d49d7158
原文节选
第二十六条（节选）　市人民政府在年度生态环境保护目标责任考核中，对未完成扬尘污染防治目标的，应当约谈县（市、区）人民政府和部门主要负责人，督促其限期整改，并向社会公开约谈情况。
并列公开核对
-/
def check_9ac9a2dbc9d8_26 : Rule := ⟨"市人民政府在年度生态环境保护目标责任考核中，对未完成扬尘污染防治目标的，", "约谈县（市、区）人民政府和部门主要负责人，督促其限期整改", .audience "向社会", "公开约谈情况"⟩
theorem rule_9ac9a2dbc9d8_26 (e : Evidence) :
    review check_9ac9a2dbc9d8_26 e = .met ↔ fulfilled check_9ac9a2dbc9d8_26 e :=
  met_iff check_9ac9a2dbc9d8_26 e
example : tests check_9ac9a2dbc9d8_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《十堰市武当山古建筑群保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ccc156ff3
原文节选
第十八条（节选）　对游客集中的参观游览场所应当控制游客流量，核定并公布其日最大承载量和瞬时最大承载量，
并列行为核对
-/
def check_9e6c0abf6ecb_18 : Rule := ⟨"对游客集中的参观游览场所", "控制游客流量，核定", .none, "公布其日最大承载量和瞬时最大承载量"⟩
theorem rule_9e6c0abf6ecb_18 (e : Evidence) :
    review check_9e6c0abf6ecb_18 e = .met ↔ fulfilled check_9e6c0abf6ecb_18 e :=
  met_iff check_9e6c0abf6ecb_18 e
example : tests check_9e6c0abf6ecb_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《十堰市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941beabbde7f70
原文节选
第十条（节选）　开发建设单位在规划建设时应当会同燃气经营者确定供气的气种、供气方式和时间等，并按照国家和湖北省的规定预留燃气设施安装位置。
并列行为核对
-/
def check_0a8b83b4af27_10 : Rule := ⟨"开发建设单位在规划建设时", "会同燃气经营者确定供气的气种、供气方式和时间等", .none, "按照国家和湖北省的规定预留燃气设施安装位置"⟩
theorem rule_0a8b83b4af27_10 (e : Evidence) :
    review check_0a8b83b4af27_10 e = .met ↔ fulfilled check_0a8b83b4af27_10 e :=
  met_iff check_0a8b83b4af27_10 e
example : tests check_0a8b83b4af27_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
