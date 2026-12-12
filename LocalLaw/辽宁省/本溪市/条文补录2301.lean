import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《本溪市制定地方性法规程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801648d42de
原文节选
第三十六条（节选）　提出法规案，应当同时提出法规草案文本及其说明，并提供必要的资料。
并列行为核对
-/
def check_d80fd827f5dc_36 : Rule := ⟨"提出法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的资料"⟩
theorem rule_d80fd827f5dc_36 (e : Evidence) :
    review check_d80fd827f5dc_36 e = .met ↔ fulfilled check_d80fd827f5dc_36 e :=
  met_iff check_d80fd827f5dc_36 e
example : tests check_d80fd827f5dc_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《本溪市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1518f494491
原文节选
第二十三条（节选）　城市公共交通经营者从事线路运营的，应当向市道路运输管理机构提出申请，依法取得城市公共交通线路运营权，并签订线路特许经营协议，
并列行为核对
-/
def check_85417078c8b3_23 : Rule := ⟨"城市公共交通经营者从事线路运营的，", "向市道路运输管理机构提出申请，依法取得城市公共交通线路运营权", .none, "签订线路特许经营协议"⟩
theorem rule_85417078c8b3_23 (e : Evidence) :
    review check_85417078c8b3_23 e = .met ↔ fulfilled check_85417078c8b3_23 e :=
  met_iff check_85417078c8b3_23 e
example : tests check_85417078c8b3_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《本溪市城市房屋室内装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280328ba44d1
原文节选
第十七条（节选）　房屋室内装饰装修工程施工时，装饰装修企业和从业人员应当服从物业服务企业或房屋管理单位的管理，并按照《房屋装饰装修管理协议》要求进行施工，
并列行为核对
-/
def check_41179af19f2f_17 : Rule := ⟨"房屋室内装饰装修工程施工时，装饰装修企业和从业人员", "服从物业服务企业或房屋管理单位的管理", .none, "按照《房屋装饰装修管理协议》要求进行施工"⟩
theorem rule_41179af19f2f_17 (e : Evidence) :
    review check_41179af19f2f_17 e = .met ↔ fulfilled check_41179af19f2f_17 e :=
  met_iff check_41179af19f2f_17 e
example : tests check_41179af19f2f_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《本溪市城市房屋室内装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280328ba44d1
原文节选
第二十一条（节选）　房屋室内装饰装修应当保证房屋的质量和结构安全，并按照国家有关装饰装修强制性标准、行业标准进行设计、施工、监理、检测。
并列行为核对
-/
def check_41179af19f2f_21 : Rule := ⟨"房屋室内装饰装修", "保证房屋的质量和结构安全", .none, "按照国家有关装饰装修强制性标准、行业标准进行设计、施工、监理、检测"⟩
theorem rule_41179af19f2f_21 (e : Evidence) :
    review check_41179af19f2f_21 e = .met ↔ fulfilled check_41179af19f2f_21 e :=
  met_iff check_41179af19f2f_21 e
example : tests check_41179af19f2f_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《本溪市城市房屋室内装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280328ba44d1
原文节选
第二十八条（节选）　环境污染检测机构接受委托后，应当按照国家、行业的标准和规范进行检测，向委托人提交书面检测报告，并对检测报告的真实性、准确性负责。
并列行为核对
-/
def check_41179af19f2f_28 : Rule := ⟨"环境污染检测机构接受委托后，", "按照国家、行业的标准和规范进行检测，向委托人提交书面检测报告", .none, "对检测报告的真实性、准确性负责"⟩
theorem rule_41179af19f2f_28 (e : Evidence) :
    review check_41179af19f2f_28 e = .met ↔ fulfilled check_41179af19f2f_28 e :=
  met_iff check_41179af19f2f_28 e
example : tests check_41179af19f2f_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《本溪市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280319db44c0
原文节选
第三十三条（节选）　排水用户需要向城市公共排水管网连接户管的，应当向市政设施行政主管部门提出申请，取得城市排水许可，并按照城市排水许可管理规定，
并列行为核对
-/
def check_e302e78354fc_33 : Rule := ⟨"排水用户需要向城市公共排水管网连接户管的，", "向市政设施行政主管部门提出申请，取得城市排水许可", .none, "按照城市排水许可管理规定"⟩
theorem rule_e302e78354fc_33 (e : Evidence) :
    review check_e302e78354fc_33 e = .met ↔ fulfilled check_e302e78354fc_33 e :=
  met_iff check_e302e78354fc_33 e
example : tests check_e302e78354fc_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文节选
第八条（节选）　开发建设单位应当制作物业管理用房标牌并予以公示。
并列行为核对
-/
def check_aebbb4524b01_8 : Rule := ⟨"开发建设单位", "制作物业管理用房标牌", .none, "予以公示"⟩
theorem rule_aebbb4524b01_8 (e : Evidence) :
    review check_aebbb4524b01_8 e = .met ↔ fulfilled check_aebbb4524b01_8 e :=
  met_iff check_aebbb4524b01_8 e
example : tests check_aebbb4524b01_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
