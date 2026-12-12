import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《湖州市城乡社区体育健身设施管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196578ef30e5675
原文节选
第十三条（节选）　体育主管部门应当会同有关部门，定期组织巡查抽查，加强安全监督管理，并提供业务指导和技术支持。
并列行为核对
-/
def check_62ccfc1bdc97_13 : Rule := ⟨"体育主管部门", "会同有关部门，定期组织巡查抽查，加强安全监督管理", .none, "提供业务指导和技术支持"⟩
theorem rule_62ccfc1bdc97_13 (e : Evidence) :
    review check_62ccfc1bdc97_13 e = .met ↔ fulfilled check_62ccfc1bdc97_13 e :=
  met_iff check_62ccfc1bdc97_13 e
example : tests check_62ccfc1bdc97_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b2975734178
原文节选
第十八条（节选）　因公共建设工程施工等特殊情况确需挖掘的，建设单位应当报市、区县人民政府批准，并向社会公告挖掘范围、时限等内容。
并列公开核对
-/
def check_772446791586_18 : Rule := ⟨"因公共建设工程施工等特殊情况确需挖掘的，建设单位", "报市、区县人民政府批准", .audience "向社会", "公告挖掘范围、时限等内容"⟩
theorem rule_772446791586_18 (e : Evidence) :
    review check_772446791586_18 e = .met ↔ fulfilled check_772446791586_18 e :=
  met_iff check_772446791586_18 e
example : tests check_772446791586_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《湖州市绿色航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b28f72e4168
原文节选
第十八条（节选）　市交通运输主管部门应当组织制定客运船舶停靠站点管理办法，明确停靠站点选址、建设规范、运营管理、安全监管等方面的具体要求，并报市人民政府同意后公布实施。
并列行为核对
-/
def check_52f1fd04151d_18 : Rule := ⟨"市交通运输主管部门", "组织制定客运船舶停靠站点管理办法，明确停靠站点选址、建设规范、运营管理、安全监管等方面的具体要求", .none, "报市人民政府同意后公布实施"⟩
theorem rule_52f1fd04151d_18 (e : Evidence) :
    review check_52f1fd04151d_18 e = .met ↔ fulfilled check_52f1fd04151d_18 e :=
  met_iff check_52f1fd04151d_18 e
example : tests check_52f1fd04151d_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖州市绿色航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b28f72e4168
原文节选
第二十三条（节选）　港口、码头、水上服务区等应当配备符合有关标准和要求的船舶水污染物接收设施，做好与城市公共转运、处置设施的衔接，并加强日常维护和管理，
并列行为核对
-/
def check_52f1fd04151d_23 : Rule := ⟨"港口、码头、水上服务区等", "配备符合有关标准和要求的船舶水污染物接收设施，做好与城市公共转运、处置设施的衔接", .none, "加强日常维护和管理"⟩
theorem rule_52f1fd04151d_23 (e : Evidence) :
    review check_52f1fd04151d_23 e = .met ↔ fulfilled check_52f1fd04151d_23 e :=
  met_iff check_52f1fd04151d_23 e
example : tests check_52f1fd04151d_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖州市青年入乡发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdf37c322ebe
原文节选
第十条（节选）　市、区县人民政府应当加快人工智能公共服务平台、高质量数据集等规划建设，丰富并向青年开放应用场景，
并列行为核对
-/
def check_ffaaabdffade_10 : Rule := ⟨"市、区县人民政府", "加快人工智能公共服务平台、高质量数据集等规划建设，丰富", .none, "向青年开放应用场景"⟩
theorem rule_ffaaabdffade_10 (e : Evidence) :
    review check_ffaaabdffade_10 e = .met ↔ fulfilled check_ffaaabdffade_10 e :=
  met_iff check_ffaaabdffade_10 e
example : tests check_ffaaabdffade_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
