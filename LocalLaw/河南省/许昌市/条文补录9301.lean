import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《许昌市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cc971603837
原文节选
第六条（节选）　总体规划按照下列程序编制和审批：（一）许昌市城市总体规划由市人民政府组织编制，报省人民政府审批。（二）禹州市、长葛市城市总体规划由本级人民政府组织编制，报省人民政府审批。（三）襄城县、鄢陵县人民政府组织编制县人民政府所在镇的总体规划，报市人民政府审批，并报省人民政府备案。（四）建安区所属镇的总体规划由镇人民政府组织编制，报市人民政府审批。（五）其他镇的总体规划由镇人民政府组织编制，经县（市）人民政府审批后，报市人民政府备案。
按项核对办理规定
-/
def check_751fefcb07a5_6 : Rule :=
  ⟨"总体规划按照下列程序编制和审批：", .standard, ["许昌市城市总体规划由市人民政府组织编制，报省人民政府审批", "禹州市、长葛市城市总体规划由本级人民政府组织编制，报省人民政府审批", "襄城县、鄢陵县人民政府组织编制县人民政府所在镇的总体规划，报市人民政府审批，并报省人民政府备案", "建安区所属镇的总体规划由镇人民政府组织编制，报市人民政府审批", "其他镇的总体规划由镇人民政府组织编制，经县（市）人民政府审批后，报市人民政府备案"]⟩
theorem rule_751fefcb07a5_6 (i : Nat) (e : Evidence) :
    review check_751fefcb07a5_6 i e = positive check_751fefcb07a5_6.mode ↔
    e.scope check_751fefcb07a5_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_751fefcb07a5_6 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_751fefcb07a5_6 i e
example : tests check_751fefcb07a5_6 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《许昌市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cc971603837
原文节选
第二十一条（节选）　按照国家规定需要有关部门批准、核准的建设项目，以划拨方式提供国有建设用地使用权的，建设单位在报送有关主管部门批准、核准前，应当持下列材料向城乡规划主管部门申请核发选址意见书：（一）建设项目选址申请书；（二）营业执照、事业单位法人证书或者组织机构代码证；（三）拟建项目的相关证明文件和规划选址论证报告；（四）标绘有建设项目拟用地位置的规定比例尺的地形图；（五）法律、法规规定的其他材料。
按项核对办理要求
-/
def check_751fefcb07a5_21 : Rule :=
  ⟨"按照国家规定需要有关部门批准、核准的建设项目，以划拨方式提供国有建设用地使用权的，建设单位在报送有关主管部门批准、核准前，应当持下列材料向城乡规划主管部门申请核发选址意见书：", .duty, ["建设项目选址申请书", "营业执照、事业单位法人证书或者组织机构代码证", "拟建项目的相关证明文件和规划选址论证报告", "标绘有建设项目拟用地位置的规定比例尺的地形图", "法律、法规规定的其他材料"]⟩
theorem rule_751fefcb07a5_21 (i : Nat) (e : Evidence) :
    review check_751fefcb07a5_21 i e = positive check_751fefcb07a5_21.mode ↔
    e.scope check_751fefcb07a5_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_751fefcb07a5_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_751fefcb07a5_21 i e
example : tests check_751fefcb07a5_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《许昌市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cc971603837
原文节选
第二十三条（节选）　在城市、镇规划区内以划拨方式提供国有建设用地使用权的建设项目，经有关部门批准、核准、备案后，在办理土地划拨手续前，建设单位应当持下列材料向市、县（市）城乡规划主管部门申请核发建设用地规划许可证：（一）建设用地规划许可申请书；（二）建设项目选址意见书；（三）建设项目批准、核准、备案文件；（四）标绘有建设项目拟用地位置的规定比例尺的地形图；（五）法律、法规规定的其他材料。
按项核对办理要求
-/
def check_751fefcb07a5_23 : Rule :=
  ⟨"在城市、镇规划区内以划拨方式提供国有建设用地使用权的建设项目，经有关部门批准、核准、备案后，在办理土地划拨手续前，建设单位应当持下列材料向市、县（市）城乡规划主管部门申请核发建设用地规划许可证：", .duty, ["建设用地规划许可申请书", "建设项目选址意见书", "建设项目批准、核准、备案文件", "标绘有建设项目拟用地位置的规定比例尺的地形图", "法律、法规规定的其他材料"]⟩
theorem rule_751fefcb07a5_23 (i : Nat) (e : Evidence) :
    review check_751fefcb07a5_23 i e = positive check_751fefcb07a5_23.mode ↔
    e.scope check_751fefcb07a5_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_751fefcb07a5_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_751fefcb07a5_23 i e
example : tests check_751fefcb07a5_23 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《许昌市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cc971603837
原文节选
第二十四条（节选）　在城市、镇规划区内以出让方式提供国有建设用地使用权的建设项目，在签订含有城乡规划主管部门提出的规划条件的国有建设用地使用权出让合同后，建设单位应当持下列材料向市、县（市）城乡规划主管部门申请核发建设用地规划许可证：（一）建设用地规划许可申请书；（二）建设项目审批、核准、备案文件；（三）国有建设用地使用权出让合同；（四）标绘有建设项目拟用地位置的规定比例尺的地形图；（五）法律、法规规定的其他材料。
按项核对办理要求
-/
def check_751fefcb07a5_24 : Rule :=
  ⟨"在城市、镇规划区内以出让方式提供国有建设用地使用权的建设项目，在签订含有城乡规划主管部门提出的规划条件的国有建设用地使用权出让合同后，建设单位应当持下列材料向市、县（市）城乡规划主管部门申请核发建设用地规划许可证：", .duty, ["建设用地规划许可申请书", "建设项目审批、核准、备案文件", "国有建设用地使用权出让合同", "标绘有建设项目拟用地位置的规定比例尺的地形图", "法律、法规规定的其他材料"]⟩
theorem rule_751fefcb07a5_24 (i : Nat) (e : Evidence) :
    review check_751fefcb07a5_24 i e = positive check_751fefcb07a5_24.mode ↔
    e.scope check_751fefcb07a5_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_751fefcb07a5_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_751fefcb07a5_24 i e
example : tests check_751fefcb07a5_24 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《许昌市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cc971603837
原文节选
第二十五条（节选）　在城市、镇总体规划确定的建设用地范围内，进行新建、改建、扩建建筑物、构筑物以及道路、管线和其他工程建设的，建设单位或者个人应当持下列材料向市、县（市）城乡规划主管部门或者省人民政府确定的镇人民政府申请核发建设工程规划许可证：（一）建设工程规划许可申请书；（二）使用土地的有关证明文件；（三）建设项目批准、核准、备案文件；（四）建设工程设计方案；（五）依照规定需要建设单位编制修建性详细规划的建设项目，应当提交修建性详细规划；（六）法律、法规规定的其他材料。
按项核对办理要求
-/
def check_751fefcb07a5_25 : Rule :=
  ⟨"在城市、镇总体规划确定的建设用地范围内，进行新建、改建、扩建建筑物、构筑物以及道路、管线和其他工程建设的，建设单位或者个人应当持下列材料向市、县（市）城乡规划主管部门或者省人民政府确定的镇人民政府申请核发建设工程规划许可证：", .duty, ["建设工程规划许可申请书", "使用土地的有关证明文件", "建设项目批准、核准、备案文件", "建设工程设计方案", "依照规定需要建设单位编制修建性详细规划的建设项目，应当提交修建性详细规划", "法律、法规规定的其他材料"]⟩
theorem rule_751fefcb07a5_25 (i : Nat) (e : Evidence) :
    review check_751fefcb07a5_25 i e = positive check_751fefcb07a5_25.mode ↔
    e.scope check_751fefcb07a5_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_751fefcb07a5_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_751fefcb07a5_25 i e
example : tests check_751fefcb07a5_25 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《许昌市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cc971603837
原文节选
第三十二条（节选）　在乡、村庄规划区内，建设单位或者个人使用农村集体土地进行乡镇企业、公共服务设施、公益事业建设的，应当持下列材料向乡镇人民政府提出申请，由乡镇人民政府提出初审意见后，报县（市）城乡规划主管部门核发乡村建设规划许可证：（一）乡村建设规划许可申请书；（二）申请人身份证明或者建设单位营业执照；（三）建设项目批准、核准、备案文件；（四）现状土地使用权属证明；（五）建设工程设计方案；（六）现状地形图；（七）法律、法规规定的其他材料。
按项核对办理要求
-/
def check_751fefcb07a5_32 : Rule :=
  ⟨"在乡、村庄规划区内，建设单位或者个人使用农村集体土地进行乡镇企业、公共服务设施、公益事业建设的，应当持下列材料向乡镇人民政府提出申请，由乡镇人民政府提出初审意见后，报县（市）城乡规划主管部门核发乡村建设规划许可证：", .duty, ["乡村建设规划许可申请书", "申请人身份证明或者建设单位营业执照", "建设项目批准、核准、备案文件", "现状土地使用权属证明", "建设工程设计方案", "现状地形图", "法律、法规规定的其他材料"]⟩
theorem rule_751fefcb07a5_32 (i : Nat) (e : Evidence) :
    review check_751fefcb07a5_32 i e = positive check_751fefcb07a5_32.mode ↔
    e.scope check_751fefcb07a5_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_751fefcb07a5_32 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_751fefcb07a5_32 i e
example : tests check_751fefcb07a5_32 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《许昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6891105646
原文节选
第二十三条（节选）　禁止在下列区域设置建筑垃圾消纳场：（一）生态保护红线区域；（二）饮用水源保护区；（三）永久基本农田集中区域和生态公益林地；（四）河流、湖泊、水库、渠道等保护范围；（五）自然保护区、风景名胜区；（六）法律、法规规定的其他区域。
按项核对明列禁止
-/
def check_8a509f1694d2_23 : Rule :=
  ⟨"禁止在下列区域设置建筑垃圾消纳场：", .ban, ["生态保护红线区域", "饮用水源保护区", "永久基本农田集中区域和生态公益林地", "河流、湖泊、水库、渠道等保护范围", "自然保护区、风景名胜区", "法律、法规规定的其他区域"]⟩
theorem rule_8a509f1694d2_23 (i : Nat) (e : Evidence) :
    review check_8a509f1694d2_23 i e = positive check_8a509f1694d2_23.mode ↔
    e.scope check_8a509f1694d2_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8a509f1694d2_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8a509f1694d2_23 i e
example : tests check_8a509f1694d2_23 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《许昌市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b56a67a4f42
原文节选
第十九条（节选）　市、县（市）、区人民政府应当健全“高效办成一件事”重点事项清单管理机制和常态化推进机制，明确牵头部门、配合部门及各自职责，推动下列事项集成办理：（一）企业开办、生产、经营、变更、注销等全生命周期相关政务服务事项；（二）工程建设项目联合审批、验收等相关政务服务事项；（三）个人出生、入学、就业、就医、婚育、退休、死亡等全生命周期相关政务服务事项；（四）不动产登记涉及的房产交易、税费缴纳、水电气热网联动过户等相关政务服务事项；（五）其他与本地企业和群众生产生活密切相关、关联性强、办理频率高、办理时间相对集中的政务服务事项。
按项核对办理要求
-/
def check_c8ebe208d210_19 : Rule :=
  ⟨"市、县（市）、区人民政府应当健全“高效办成一件事”重点事项清单管理机制和常态化推进机制，明确牵头部门、配合部门及各自职责，推动下列事项集成办理：", .duty, ["企业开办、生产、经营、变更、注销等全生命周期相关政务服务事项", "工程建设项目联合审批、验收等相关政务服务事项", "个人出生、入学、就业、就医、婚育、退休、死亡等全生命周期相关政务服务事项", "不动产登记涉及的房产交易、税费缴纳、水电气热网联动过户等相关政务服务事项", "其他与本地企业和群众生产生活密切相关、关联性强、办理频率高、办理时间相对集中的政务服务事项"]⟩
theorem rule_c8ebe208d210_19 (i : Nat) (e : Evidence) :
    review check_c8ebe208d210_19 i e = positive check_c8ebe208d210_19.mode ↔
    e.scope check_c8ebe208d210_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c8ebe208d210_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c8ebe208d210_19 i e
example : tests check_c8ebe208d210_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《许昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efa09e7c58ed
原文节选
第十一条（节选）　公民应当遵守下列规定，推进文明乡村、文明社区建设：（一）不违规饲养家禽家畜；（二）不违规占用河堤、道路或者其他公共空间种植、养殖；（三）文明节俭办理婚丧喜庆事宜，不索要高价彩礼，抵制铺张浪费、恶俗闹婚、薄养厚葬等陋习；（四）法律、法规规定的其他情形。
按项核对办理要求
-/
def check_f5baf8e9b95c_11 : Rule :=
  ⟨"公民应当遵守下列规定，推进文明乡村、文明社区建设：", .duty, ["不违规饲养家禽家畜", "不违规占用河堤、道路或者其他公共空间种植、养殖", "文明节俭办理婚丧喜庆事宜，不索要高价彩礼，抵制铺张浪费、恶俗闹婚、薄养厚葬等陋习", "法律、法规规定的其他情形"]⟩
theorem rule_f5baf8e9b95c_11 (i : Nat) (e : Evidence) :
    review check_f5baf8e9b95c_11 i e = positive check_f5baf8e9b95c_11.mode ↔
    e.scope check_f5baf8e9b95c_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f5baf8e9b95c_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f5baf8e9b95c_11 i e
example : tests check_f5baf8e9b95c_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《许昌市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f55a3be55b8
原文节选
第十三条（节选）　市、县（市、区）人民政府应当采取以下措施，保障城市道路畅通，减少机动车排气污染：（一）加强城市道路及其配套设施的建设和管理，优化城市路网结构，实现人行道、非机动车道、机动车道的连续、畅通；（二）优先发展城市公共交通，完善城市公共交通规划，丰富公共交通出行方式，优化公共交通线路、站点及设施设置，提高市民公共交通出行比例；（三）恶劣天气和机动车通行的高峰时段，在易拥堵路段、路口增加警力，及时疏导交通；（四）中小学校、幼儿园错时上学、放学，引导家长按时有序接送学生或者安排校车集中接送学生；（五）利用广播电台、微信公众号等方式及时发布城市道路拥堵信息，提醒市民及时绕行；（六）其他有利于绿色出行及道路交通畅通有序的措施。
按项核对办理要求
-/
def check_52e7d72d2274_13 : Rule :=
  ⟨"市、县（市、区）人民政府应当采取以下措施，保障城市道路畅通，减少机动车排气污染：", .duty, ["加强城市道路及其配套设施的建设和管理，优化城市路网结构，实现人行道、非机动车道、机动车道的连续、畅通", "优先发展城市公共交通，完善城市公共交通规划，丰富公共交通出行方式，优化公共交通线路、站点及设施设置，提高市民公共交通出行比例", "恶劣天气和机动车通行的高峰时段，在易拥堵路段、路口增加警力，及时疏导交通", "中小学校、幼儿园错时上学、放学，引导家长按时有序接送学生或者安排校车集中接送学生", "利用广播电台、微信公众号等方式及时发布城市道路拥堵信息，提醒市民及时绕行", "其他有利于绿色出行及道路交通畅通有序的措施"]⟩
theorem rule_52e7d72d2274_13 (i : Nat) (e : Evidence) :
    review check_52e7d72d2274_13 i e = positive check_52e7d72d2274_13.mode ↔
    e.scope check_52e7d72d2274_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_52e7d72d2274_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_52e7d72d2274_13 i e
example : tests check_52e7d72d2274_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
