import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《淮南市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e96a6d28c9
原文节选
第七条（节选）　市、县城乡规划行政主管部门编制、审查控制性详细规划，应当征求同级教育行政主管部门意见，并按照中小学校、幼儿园布局专项规划预留中小学校、幼儿园建设用地。
并列行为核对
-/
def check_1ac784f9fbd1_7 : Rule := ⟨"市、县城乡规划行政主管部门编制、审查控制性详细规划，", "征求同级教育行政主管部门意见", .none, "按照中小学校、幼儿园布局专项规划预留中小学校、幼儿园建设用地"⟩
theorem rule_1ac784f9fbd1_7 (e : Evidence) :
    review check_1ac784f9fbd1_7 e = .met ↔ fulfilled check_1ac784f9fbd1_7 e :=
  met_iff check_1ac784f9fbd1_7 e
example : tests check_1ac784f9fbd1_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《淮南市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285696fa15f0
原文节选
第十二条（节选）　向市人民代表大会提出法规案，应当同时提交法规草案文本及其说明，并提供必要的资料。
并列行为核对
-/
def check_d12bfe2853d5_12 : Rule := ⟨"向市人民代表大会提出法规案，", "同时提交法规草案文本及其说明", .none, "提供必要的资料"⟩
theorem rule_d12bfe2853d5_12 (e : Evidence) :
    review check_d12bfe2853d5_12 e = .met ↔ fulfilled check_d12bfe2853d5_12 e :=
  met_iff check_d12bfe2853d5_12 e
example : tests check_d12bfe2853d5_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《淮南市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5052a70d1498
原文节选
第十条（节选）　市、县自然资源和规划管理部门应当根据城市交通发展和停车需求变化情况，每两年对建筑物配建停车泊位标准实施情况进行评估，按照规定程序调整停车泊位配建标准，并向社会进行公示。
并列行为核对
-/
def check_6c355f97f29f_10 : Rule := ⟨"市、县自然资源和规划管理部门", "根据城市交通发展和停车需求变化情况，每两年对建筑物配建停车泊位标准实施情况进行评估，按照规定程序调整停车泊位配建标准", .none, "向社会进行公示"⟩
theorem rule_6c355f97f29f_10 (e : Evidence) :
    review check_6c355f97f29f_10 e = .met ↔ fulfilled check_6c355f97f29f_10 e :=
  met_iff check_6c355f97f29f_10 e
example : tests check_6c355f97f29f_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《淮南市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a339b2eb0
原文节选
第三十四条（节选）　在城市中心区和繁华地段清扫保洁，应当在人流量最少的时间进行，并采取降尘措施。
并列行为核对
-/
def check_8c9f6a70c9f2_34 : Rule := ⟨"在城市中心区和繁华地段清扫保洁，", "在人流量最少的时间进行", .none, "采取降尘措施"⟩
theorem rule_8c9f6a70c9f2_34 (e : Evidence) :
    review check_8c9f6a70c9f2_34 e = .met ↔ fulfilled check_8c9f6a70c9f2_34 e :=
  met_iff check_8c9f6a70c9f2_34 e
example : tests check_8c9f6a70c9f2_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《淮南市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a339b2eb0
原文节选
第四十四条（节选）　市区、广场、城市主要道路两侧、集贸市场、大型商场、居民住宅区等群众活动频繁的公共场所应当设置公厕，并设立明显的标志和指路牌。
并列行为核对
-/
def check_8c9f6a70c9f2_44 : Rule := ⟨"市区、广场、城市主要道路两侧、集贸市场、大型商场、居民住宅区等群众活动频繁的公共场所", "设置公厕", .none, "设立明显的标志和指路牌"⟩
theorem rule_8c9f6a70c9f2_44 (e : Evidence) :
    review check_8c9f6a70c9f2_44 e = .met ↔ fulfilled check_8c9f6a70c9f2_44 e :=
  met_iff check_8c9f6a70c9f2_44 e
example : tests check_8c9f6a70c9f2_44 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《淮南市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855bc80c2ed0
原文节选
第三十六条（节选）　从事饮食服务的单位和个人应当使用清洁能源，并按照有关规定安装油烟净化装置，
并列行为核对
-/
def check_46977e581c83_36 : Rule := ⟨"从事饮食服务的单位和个人", "使用清洁能源", .none, "按照有关规定安装油烟净化装置"⟩
theorem rule_46977e581c83_36 (e : Evidence) :
    review check_46977e581c83_36 e = .met ↔ fulfilled check_46977e581c83_36 e :=
  met_iff check_46977e581c83_36 e
example : tests check_46977e581c83_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《淮南市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da20e166752c
原文节选
第二十条（节选）　城市绿化养护管理责任人应当按照国家、省市城市绿化养护标准做好城市绿化养护管理工作，确保苗木成活率，并做好防火及灾害性天气的应急防护措施。
并列行为核对
-/
def check_108a9d5d5014_20 : Rule := ⟨"城市绿化养护管理责任人", "按照国家、省市城市绿化养护标准做好城市绿化养护管理工作，确保苗木成活率", .none, "做好防火及灾害性天气的应急防护措施"⟩
theorem rule_108a9d5d5014_20 (e : Evidence) :
    review check_108a9d5d5014_20 e = .met ↔ fulfilled check_108a9d5d5014_20 e :=
  met_iff check_108a9d5d5014_20 e
example : tests check_108a9d5d5014_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《淮南市寿州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855b0433151e
原文节选
第十八条（节选）　寿县人民政府应当编制寿州古城人口疏散规划、人口迁出年度计划，并予以公示，
并列行为核对
-/
def check_946d9b13395d_18 : Rule := ⟨"寿县人民政府", "编制寿州古城人口疏散规划、人口迁出年度计划", .none, "予以公示"⟩
theorem rule_946d9b13395d_18 (e : Evidence) :
    review check_946d9b13395d_18 e = .met ↔ fulfilled check_946d9b13395d_18 e :=
  met_iff check_946d9b13395d_18 e
example : tests check_946d9b13395d_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《淮南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed037aa17303a
原文节选
第二十八条（节选）　因特殊情况确需挖掘的，应当经市城乡建设行政主管部门审查后报市人民政府批准，并按照规定交纳城市道路挖掘修复费。
并列行为核对
-/
def check_060a05c4725d_28 : Rule := ⟨"因特殊情况确需挖掘的，", "经市城乡建设行政主管部门审查后报市人民政府批准", .none, "按照规定交纳城市道路挖掘修复费"⟩
theorem rule_060a05c4725d_28 (e : Evidence) :
    review check_060a05c4725d_28 e = .met ↔ fulfilled check_060a05c4725d_28 e :=
  met_iff check_060a05c4725d_28 e
example : tests check_060a05c4725d_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《淮南市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855b8e9e2ecd
原文节选
第二十一条（节选）　运输煤炭、煤矸石、粉煤灰、渣土、水泥等易起尘物料的，应当使用符合条件的车辆，并按照规定时间和路线行驶，
并列行为核对
-/
def check_a2f3a4273e43_21 : Rule := ⟨"运输煤炭、煤矸石、粉煤灰、渣土、水泥等易起尘物料的，", "使用符合条件的车辆", .none, "按照规定时间和路线行驶"⟩
theorem rule_a2f3a4273e43_21 (e : Evidence) :
    review check_a2f3a4273e43_21 e = .met ↔ fulfilled check_a2f3a4273e43_21 e :=
  met_iff check_a2f3a4273e43_21 e
example : tests check_a2f3a4273e43_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《淮南市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dca3b71b6d
原文节选
第九条（节选）　有关实施责任主体应当按照重点普法目录的要求制定具体实施方案，并报市司法行政部门备案。
并列行为核对
-/
def check_ab71613475ed_9 : Rule := ⟨"有关实施责任主体", "按照重点普法目录的要求制定具体实施方案", .none, "报市司法行政部门备案"⟩
theorem rule_ab71613475ed_9 (e : Evidence) :
    review check_ab71613475ed_9 e = .met ↔ fulfilled check_ab71613475ed_9 e :=
  met_iff check_ab71613475ed_9 e
example : tests check_ab71613475ed_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
