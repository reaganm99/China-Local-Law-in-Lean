import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《泉州市中山路骑楼建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c58145db3031
原文节选
第十三条（节选）　保护责任人修缮骑楼建筑的，应当按照保护图则的要求编制修缮设计方案，
行动与明示依据核对
-/
def check_b690f3e35f83_13 : Rule := ⟨"保护责任人修缮骑楼建筑的，", .reference, "按照保护图则的要求", "编制修缮设计方案"⟩
theorem rule_b690f3e35f83_13 (e : Evidence) :
    review check_b690f3e35f83_13 e = .met ↔ fulfilled check_b690f3e35f83_13 e :=
  met_iff check_b690f3e35f83_13 e
example : tests check_b690f3e35f83_13 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《泉州市中山路骑楼建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c58145db3031
原文节选
第二十一条（节选）　鲤城区住建、文物、城市管理行政执法、市政管理、消防等主管部门应当按照各自职责加强对骑楼建筑保护使用情况的日常检查，
行动与明示依据核对
-/
def check_b690f3e35f83_21 : Rule := ⟨"鲤城区住建、文物、城市管理行政执法、市政管理、消防等主管部门", .reference, "按照各自职责", "加强对骑楼建筑保护使用情况的日常检查"⟩
theorem rule_b690f3e35f83_21 (e : Evidence) :
    review check_b690f3e35f83_21 e = .met ↔ fulfilled check_b690f3e35f83_21 e :=
  met_iff check_b690f3e35f83_21 e
example : tests check_b690f3e35f83_21 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《泉州市中山路骑楼建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c58145db3031
原文节选
第二十五条（节选）　市、鲤城区人民政府应当依法组织拆除骑楼建筑保护范围内的违法建筑，
行动合法性核对
-/
def check_b690f3e35f83_25 : Rule := ⟨"市、鲤城区人民政府", .lawful, "依法", "组织拆除骑楼建筑保护范围内的违法建筑"⟩
theorem rule_b690f3e35f83_25 (e : Evidence) :
    review check_b690f3e35f83_25 e = .met ↔ fulfilled check_b690f3e35f83_25 e :=
  met_iff check_b690f3e35f83_25 e
example : tests check_b690f3e35f83_25 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《泉州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7ff153f6357
原文节选
第九条（节选）　编制立法规划和年度立法计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_b81f696610d8_9 : Rule := ⟨"编制立法规划和年度立法计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_b81f696610d8_9 (e : Evidence) :
    review check_b81f696610d8_9 e = .met ↔ fulfilled check_b81f696610d8_9 e :=
  met_iff check_b81f696610d8_9 e
example : tests check_b81f696610d8_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《泉州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7ff153f6357
原文节选
第十二条（节选）　市人民代表大会有关的专门委员会、常务委员会有关工作机构应当提前参与有关方面的法规草案起草工作，
行动时效性核对
-/
def check_b81f696610d8_12 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会有关工作机构", .timing, "提前", "参与有关方面的法规草案起草工作"⟩
theorem rule_b81f696610d8_12 (e : Evidence) :
    review check_b81f696610d8_12 e = .met ↔ fulfilled check_b81f696610d8_12 e :=
  met_iff check_b81f696610d8_12 e
example : tests check_b81f696610d8_12 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《泉州市孤独症儿童关爱服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbd71416f0b69
原文节选
第三十二条（节选）　市、县（市、区）审计部门应当依法对孤独症儿童关爱服务政策资金的使用情况和相关政府购买服务进行审计监督。
行动合法性核对
-/
def check_1cb202aeb7f6_32 : Rule := ⟨"市、县（市、区）审计部门", .lawful, "依法", "对孤独症儿童关爱服务政策资金的使用情况和相关政府购买服务进行审计监督"⟩
theorem rule_1cb202aeb7f6_32 (e : Evidence) :
    review check_1cb202aeb7f6_32 e = .met ↔ fulfilled check_1cb202aeb7f6_32 e :=
  met_iff check_1cb202aeb7f6_32 e
example : tests check_1cb202aeb7f6_32 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《泉州市孤独症儿童关爱服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbd71416f0b69
原文节选
第三十三条（节选）　残疾人联合会、共产主义青年团、妇女联合会、关心下一代工作委员会等应当依法维护孤独症儿童合法权益，
行动合法性核对
-/
def check_1cb202aeb7f6_33 : Rule := ⟨"残疾人联合会、共产主义青年团、妇女联合会、关心下一代工作委员会等", .lawful, "依法", "维护孤独症儿童合法权益"⟩
theorem rule_1cb202aeb7f6_33 (e : Evidence) :
    review check_1cb202aeb7f6_33 e = .met ↔ fulfilled check_1cb202aeb7f6_33 e :=
  met_iff check_1cb202aeb7f6_33 e
example : tests check_1cb202aeb7f6_33 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《泉州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fea7e42bad
原文节选
第十六条（节选）　市、县（市、区）人民政府应当充分发挥体育用品品牌优势，
办理程度核对
-/
def check_046eb2027b2f_16 : Rule := ⟨"市、县（市、区）人民政府", .quality, "充分", "发挥体育用品品牌优势"⟩
theorem rule_046eb2027b2f_16 (e : Evidence) :
    review check_046eb2027b2f_16 e = .met ↔ fulfilled check_046eb2027b2f_16 e :=
  met_iff check_046eb2027b2f_16 e
example : tests check_046eb2027b2f_16 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《泉州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fea7e42bad
原文节选
第三十一条（节选）　市、县(市、区)人民政府应当依法将文化旅游应急管理纳入政府应急管理体系，
行动合法性核对
-/
def check_046eb2027b2f_31 : Rule := ⟨"市、县(市、区)人民政府", .lawful, "依法", "将文化旅游应急管理纳入政府应急管理体系"⟩
theorem rule_046eb2027b2f_31 (e : Evidence) :
    review check_046eb2027b2f_31 e = .met ↔ fulfilled check_046eb2027b2f_31 e :=
  met_iff check_046eb2027b2f_31 e
example : tests check_046eb2027b2f_31 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《泉州市晋江洛阳江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18553dde3696c
原文节选
第九条（节选）　低于Ⅲ类标准的干流、支流、河段应当逐步改善、提高水质。
办理程度核对
-/
def check_4a1070bdf27d_9 : Rule := ⟨"低于Ⅲ类标准的干流、支流、河段", .quality, "逐步", "改善、提高水质"⟩
theorem rule_4a1070bdf27d_9 (e : Evidence) :
    review check_4a1070bdf27d_9 e = .met ↔ fulfilled check_4a1070bdf27d_9 e :=
  met_iff check_4a1070bdf27d_9 e
example : tests check_4a1070bdf27d_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《泉州市晋江洛阳江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18553dde3696c
原文节选
第十二条（节选）　已建水电站应当严格执行最小生态下泄流量和调水方案的规定，
办理程度核对
-/
def check_4a1070bdf27d_12 : Rule := ⟨"已建水电站", .quality, "严格", "执行最小生态下泄流量和调水方案的规定"⟩
theorem rule_4a1070bdf27d_12 (e : Evidence) :
    review check_4a1070bdf27d_12 e = .met ↔ fulfilled check_4a1070bdf27d_12 e :=
  met_iff check_4a1070bdf27d_12 e
example : tests check_4a1070bdf27d_12 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《泉州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05f397317441
原文节选
第三十条（节选）　有关行业主管部门应当依法依规推进法律、金融、会计、审计、医疗、教育、家政、工程建设、生态环境、平台经济等领域从业人员和取得国家职业资格人员等重点职业人群的信用管理制度建设。
行动合法性核对
-/
def check_c3f7e276aea0_30 : Rule := ⟨"有关行业主管部门", .lawful, "依法依规", "推进法律、金融、会计、审计、医疗、教育、家政、工程建设、生态环境、平台经济等领域从业人员和取得国家职业资格人员等重点职业人群的信用管理制度建设"⟩
theorem rule_c3f7e276aea0_30 (e : Evidence) :
    review check_c3f7e276aea0_30 e = .met ↔ fulfilled check_c3f7e276aea0_30 e :=
  met_iff check_c3f7e276aea0_30 e
example : tests check_c3f7e276aea0_30 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《泉州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05f397317441
原文节选
第四十条（节选）　市、县（市、区）发展和改革、网信、市场监管、人力资源社会保障、数据管理等部门应当按照各自职责加强对社会信用服务机构从事信用服务活动的日常监督检查，
行动与明示依据核对
-/
def check_c3f7e276aea0_40 : Rule := ⟨"市、县（市、区）发展和改革、网信、市场监管、人力资源社会保障、数据管理等部门", .reference, "按照各自职责", "加强对社会信用服务机构从事信用服务活动的日常监督检查"⟩
theorem rule_c3f7e276aea0_40 (e : Evidence) :
    review check_c3f7e276aea0_40 e = .met ↔ fulfilled check_c3f7e276aea0_40 e :=
  met_iff check_c3f7e276aea0_40 e
example : tests check_c3f7e276aea0_40 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
