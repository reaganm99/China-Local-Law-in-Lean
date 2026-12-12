import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《淄博市专利管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854c8c5143a
原文节选
第二十七条（节选）　市、区县人民政府及有关部门应当推动开展专利维权援助工作，确定公益性维权援助机构。
并列两项任务
-/
def check_c70014a067ec_27 : Rule := ⟨"市、区县人民政府及有关部门", "推动开展专利维权援助工作", "确定公益性维权援助机构", []⟩
theorem rule_c70014a067ec_27 (x : Record) :
    review check_c70014a067ec_27 x = .missing ↔ gap check_c70014a067ec_27 x :=
  missing_iff check_c70014a067ec_27 x
example : tests check_c70014a067ec_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文节选
第五十二条（节选）　人力资源和社会保障部门、工会和企业代表组织应当建立完善协调劳动关系三方会议制度，研究解决工资集体协商等劳动关系中的重大问题。
并列两项任务
-/
def check_450c1c9ee4cc_52 : Rule := ⟨"人力资源和社会保障部门、工会和企业代表组织", "建立完善协调劳动关系三方会议制度", "研究解决工资集体协商等劳动关系中的重大问题", []⟩
theorem rule_450c1c9ee4cc_52 (x : Record) :
    review check_450c1c9ee4cc_52 x = .missing ↔ gap check_450c1c9ee4cc_52 x :=
  missing_iff check_450c1c9ee4cc_52 x
example : tests check_450c1c9ee4cc_52 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淄博市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f995284a
原文节选
第二十一条（节选）　市、区县人民政府应当加强信息技术推广工作，鼓励在农业、工业、服务业等行业推广应用信息技术，提高社会公共服务的信息化水平。
并列三项任务
-/
def check_a29dac7b1305_21 : Rule := ⟨"市、区县人民政府", "加强信息技术推广工作", "鼓励在农业、工业、服务业等行业推广应用信息技术", ["提高社会公共服务的信息化水平"]⟩
theorem rule_a29dac7b1305_21 (x : Record) :
    review check_a29dac7b1305_21 x = .missing ↔ gap check_a29dac7b1305_21 x :=
  missing_iff check_a29dac7b1305_21 x
example : tests check_a29dac7b1305_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淄博市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f995284a
原文节选
第二十二条（节选）　市、区县人民政府相关职能部门应当加强电子政务建设，促进系统间的互联互通，提高工作效能和服务水平。
并列三项任务
-/
def check_a29dac7b1305_22 : Rule := ⟨"市、区县人民政府相关职能部门", "加强电子政务建设", "促进系统间的互联互通", ["提高工作效能和服务水平"]⟩
theorem rule_a29dac7b1305_22 (x : Record) :
    review check_a29dac7b1305_22 x = .missing ↔ gap check_a29dac7b1305_22 x :=
  missing_iff check_a29dac7b1305_22 x
example : tests check_a29dac7b1305_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淄博市全域公园城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a12587d1750b
原文节选
第六条（节选）　市、区县人民政府应当建立社会参与机制，引导单位和个人自建身边园林绿地，鼓励公益组织和志愿者开展全域公园城市建设管理志愿服务活动，支持社会各界参与全域公园城市建设管理。
并列四项任务
-/
def check_4e77e667146b_6 : Rule := ⟨"市、区县人民政府", "建立社会参与机制", "引导单位和个人自建身边园林绿地", ["鼓励公益组织和志愿者开展全域公园城市建设管理志愿服务活动", "支持社会各界参与全域公园城市建设管理"]⟩
theorem rule_4e77e667146b_6 (x : Record) :
    review check_4e77e667146b_6 x = .missing ↔ gap check_4e77e667146b_6 x :=
  missing_iff check_4e77e667146b_6 x
example : tests check_4e77e667146b_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淄博市全域公园城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a12587d1750b
原文节选
第二十九条（节选）　市、区县人民政府应当优化产业布局，推动集设计、研发、生产、生活、生态多功能于一体的产业功能区建设，促进产业与城市融合发展。
并列三项任务
-/
def check_4e77e667146b_29 : Rule := ⟨"市、区县人民政府", "优化产业布局", "推动集设计、研发、生产、生活、生态多功能于一体的产业功能区建设", ["促进产业与城市融合发展"]⟩
theorem rule_4e77e667146b_29 (x : Record) :
    review check_4e77e667146b_29 x = .missing ↔ gap check_4e77e667146b_29 x :=
  missing_iff check_4e77e667146b_29 x
example : tests check_4e77e667146b_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淄博市全域公园城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a12587d1750b
原文节选
第三十条（节选）　市、区县人民政府应当加强对绿色产业政策扶持，落实产业准入制度，引导资源向绿色高效集约方向聚集，促进新兴产业发展壮大，构建现代产业体系。
并列五项任务
-/
def check_4e77e667146b_30 : Rule := ⟨"市、区县人民政府", "加强对绿色产业政策扶持", "落实产业准入制度", ["引导资源向绿色高效集约方向聚集", "促进新兴产业发展壮大", "构建现代产业体系"]⟩
theorem rule_4e77e667146b_30 (x : Record) :
    review check_4e77e667146b_30 x = .missing ↔ gap check_4e77e667146b_30 x :=
  missing_iff check_4e77e667146b_30 x
example : tests check_4e77e667146b_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淄博市全域公园城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a12587d1750b
原文节选
第三十一条（节选）　市、区县人民政府应当健全绿色产业创新创业激励和保障机制，统筹布局创新创业平台，提升污染治理、绿色设计、绿色制造、绿色工艺等重点领域的技术研发、中试验证、成果转化能力。
并列三项任务
-/
def check_4e77e667146b_31 : Rule := ⟨"市、区县人民政府", "健全绿色产业创新创业激励和保障机制", "统筹布局创新创业平台", ["提升污染治理、绿色设计、绿色制造、绿色工艺等重点领域的技术研发、中试验证、成果转化能力"]⟩
theorem rule_4e77e667146b_31 (x : Record) :
    review check_4e77e667146b_31 x = .missing ↔ gap check_4e77e667146b_31 x :=
  missing_iff check_4e77e667146b_31 x
example : tests check_4e77e667146b_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淄博市全域公园城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a12587d1750b
原文节选
第三十四条（节选）　市、区县人民政府应当健全城市安全防控机制，完善灾害监测预警体系，提高应急管理和重大安全风险、重大突发公共卫生事件防控救治能力。
并列三项任务
-/
def check_4e77e667146b_34 : Rule := ⟨"市、区县人民政府", "健全城市安全防控机制", "完善灾害监测预警体系", ["提高应急管理和重大安全风险、重大突发公共卫生事件防控救治能力"]⟩
theorem rule_4e77e667146b_34 (x : Record) :
    review check_4e77e667146b_34 x = .missing ↔ gap check_4e77e667146b_34 x :=
  missing_iff check_4e77e667146b_34 x
example : tests check_4e77e667146b_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淄博市全域公园城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a12587d1750b
原文节选
第三十五条（节选）　市、区县人民政府及其有关部门应当运用大数据、云计算、区块链、人工智能等前沿技术，建设智慧城市，提升城市整体运行管理、决策辅助、应急处置能力。
并列三项任务
-/
def check_4e77e667146b_35 : Rule := ⟨"市、区县人民政府及其有关部门", "运用大数据、云计算、区块链、人工智能等前沿技术", "建设智慧城市", ["提升城市整体运行管理、决策辅助、应急处置能力"]⟩
theorem rule_4e77e667146b_35 (x : Record) :
    review check_4e77e667146b_35 x = .missing ↔ gap check_4e77e667146b_35 x :=
  missing_iff check_4e77e667146b_35 x
example : tests check_4e77e667146b_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淄博市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3aa5122b5
原文节选
第三十二条（节选）　交通行政主管部门、交通运输管理机构和经营者应当建立投诉受理制度，接受乘客的投诉和社会各界的监督。
并列两项任务
-/
def check_84ff438e164a_32 : Rule := ⟨"交通行政主管部门、交通运输管理机构和经营者", "建立投诉受理制度", "接受乘客的投诉和社会各界的监督", []⟩
theorem rule_84ff438e164a_32 (x : Record) :
    review check_84ff438e164a_32 x = .missing ↔ gap check_84ff438e164a_32 x :=
  missing_iff check_84ff438e164a_32 x
example : tests check_84ff438e164a_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淄博市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec067fb377b40
原文节选
第二十四条（节选）　市、区县人民政府应当健全国土绿化服务体系，加强乡镇林业站建设。
并列两项任务
-/
def check_4eb250060ce2_24 : Rule := ⟨"市、区县人民政府", "健全国土绿化服务体系", "加强乡镇林业站建设", []⟩
theorem rule_4eb250060ce2_24 (x : Record) :
    review check_4eb250060ce2_24 x = .missing ↔ gap check_4eb250060ce2_24 x :=
  missing_iff check_4eb250060ce2_24 x
example : tests check_4eb250060ce2_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淄博市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1603612daf
原文节选
第八条（节选）　市、区县城乡建设档案管理机构、有关部门和单位应当建立城乡建设档案的接收、收集、鉴定、整理、保管、统计、销毁、保密和提供利用等管理制度，保障城乡建设档案科学、规范管理。
并列两项任务
-/
def check_acc2d22a4989_8 : Rule := ⟨"市、区县城乡建设档案管理机构、有关部门和单位", "建立城乡建设档案的接收、收集、鉴定、整理、保管、统计、销毁、保密和提供利用等管理制度", "保障城乡建设档案科学、规范管理", []⟩
theorem rule_acc2d22a4989_8 (x : Record) :
    review check_acc2d22a4989_8 x = .missing ↔ gap check_acc2d22a4989_8 x :=
  missing_iff check_acc2d22a4989_8 x
example : tests check_acc2d22a4989_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淄博市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f31d3f3304
原文节选
第七条（节选）　市、区人民政府应当推动和加强城市绿化的科学研究，增加城市绿化科研投入，推广先进技术，提高绿化水平。
并列四项任务
-/
def check_367c357a3d58_7 : Rule := ⟨"市、区人民政府", "推动和加强城市绿化的科学研究", "增加城市绿化科研投入", ["推广先进技术", "提高绿化水平"]⟩
theorem rule_367c357a3d58_7 (x : Record) :
    review check_367c357a3d58_7 x = .missing ↔ gap check_367c357a3d58_7 x :=
  missing_iff check_367c357a3d58_7 x
example : tests check_367c357a3d58_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淄博市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951312c8f6109f
原文节选
第十八条（节选）　市、区县人民政府应当加快已建成居住区公共服务设施的适老化无障碍改造，推进老旧小区坡道、楼梯扶手、电梯等与老年人日常生活密切相关的生活服务设施改造。
并列两项任务
-/
def check_027ede070cb1_18 : Rule := ⟨"市、区县人民政府", "加快已建成居住区公共服务设施的适老化无障碍改造", "推进老旧小区坡道、楼梯扶手、电梯等与老年人日常生活密切相关的生活服务设施改造", []⟩
theorem rule_027ede070cb1_18 (x : Record) :
    review check_027ede070cb1_18 x = .missing ↔ gap check_027ede070cb1_18 x :=
  missing_iff check_027ede070cb1_18 x
example : tests check_027ede070cb1_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淄博市市政基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c51047c784124
原文节选
第六条（节选）　城乡建设档案管理机构应当加强数字档案建设，运用云计算、大数据、人工智能等先进技术收集、保存市政基础设施档案数字资源，推动市政基础设施档案数字资源依法共享、开放和安全利用。
并列三项任务
-/
def check_a706f4520460_6 : Rule := ⟨"城乡建设档案管理机构", "加强数字档案建设", "运用云计算、大数据、人工智能等先进技术收集、保存市政基础设施档案数字资源", ["推动市政基础设施档案数字资源依法共享、开放和安全利用"]⟩
theorem rule_a706f4520460_6 (x : Record) :
    review check_a706f4520460_6 x = .missing ↔ gap check_a706f4520460_6 x :=
  missing_iff check_a706f4520460_6 x
example : tests check_a706f4520460_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淄博市市政基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c51047c784124
原文节选
第四十三条（节选）　城市管理部门应当制定市政基础设施突发事件应急预案，定期组织演练，提升突发事件的应急处置和保障能力。
并列三项任务
-/
def check_a706f4520460_43 : Rule := ⟨"城市管理部门", "制定市政基础设施突发事件应急预案", "定期组织演练", ["提升突发事件的应急处置和保障能力"]⟩
theorem rule_a706f4520460_43 (x : Record) :
    review check_a706f4520460_43 x = .missing ↔ gap check_a706f4520460_43 x :=
  missing_iff check_a706f4520460_43 x
example : tests check_a706f4520460_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淄博市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e759f32685
原文节选
第七条（节选）　国家机关、社会团体、企业事业单位及其他组织应当鼓励、支持志愿服务活动，维护志愿服务组织和志愿者的合法权益。
并列两项任务
-/
def check_f9c9473f78d8_7 : Rule := ⟨"国家机关、社会团体、企业事业单位及其他组织", "鼓励、支持志愿服务活动", "维护志愿服务组织和志愿者的合法权益", []⟩
theorem rule_f9c9473f78d8_7 (x : Record) :
    review check_f9c9473f78d8_7 x = .missing ↔ gap check_f9c9473f78d8_7 x :=
  missing_iff check_f9c9473f78d8_7 x
example : tests check_f9c9473f78d8_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淄博市散装水泥管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758c0b6bc958a4
原文节选
第六条（节选）　市、区县人民政府应当采取措施，鼓励科研教育机构、企业和个人进行散装水泥推广应用技术和配套设施设备的科研开发。
并列两项任务
-/
def check_a452a06586d9_6 : Rule := ⟨"市、区县人民政府", "采取措施", "鼓励科研教育机构、企业和个人进行散装水泥推广应用技术和配套设施设备的科研开发", []⟩
theorem rule_a452a06586d9_6 (x : Record) :
    review check_a452a06586d9_6 x = .missing ↔ gap check_a452a06586d9_6 x :=
  missing_iff check_a452a06586d9_6 x
example : tests check_a452a06586d9_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淄博市散装水泥管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758c0b6bc958a4
原文节选
第十二条（节选）　市、区县人民政府应当引导和促进散装水泥在农村的应用，支持农村散装水泥配送网点建设，鼓励农村居民使用散装水泥、预拌混凝土、预拌砂浆和水泥制品。
并列三项任务
-/
def check_a452a06586d9_12 : Rule := ⟨"市、区县人民政府", "引导和促进散装水泥在农村的应用", "支持农村散装水泥配送网点建设", ["鼓励农村居民使用散装水泥、预拌混凝土、预拌砂浆和水泥制品"]⟩
theorem rule_a452a06586d9_12 (x : Record) :
    review check_a452a06586d9_12 x = .missing ↔ gap check_a452a06586d9_12 x :=
  missing_iff check_a452a06586d9_12 x
example : tests check_a452a06586d9_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淄博市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758cde3c785967
原文节选
第七条（节选）　文物行政部门应当建立举报制度，公开举报电话和电子邮件地址，受理有关文物违法行为的举报。
并列三项任务
-/
def check_da961abc1585_7 : Rule := ⟨"文物行政部门", "建立举报制度", "公开举报电话和电子邮件地址", ["受理有关文物违法行为的举报"]⟩
theorem rule_da961abc1585_7 (x : Record) :
    review check_da961abc1585_7 x = .missing ↔ gap check_da961abc1585_7 x :=
  missing_iff check_da961abc1585_7 x
example : tests check_da961abc1585_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淄博市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758cde3c785967
原文节选
第二十七条（节选）　市、区县人民政府应当制定扶持政策，鼓励支持公民、法人和其他组织参与文物的保护和合理利用，研究开发相关文化产品，建立博物馆、纪念馆、展览馆。
并列四项任务
-/
def check_da961abc1585_27 : Rule := ⟨"市、区县人民政府", "制定扶持政策", "鼓励支持公民、法人和其他组织参与文物的保护和合理利用", ["研究开发相关文化产品", "建立博物馆、纪念馆、展览馆"]⟩
theorem rule_da961abc1585_27 (x : Record) :
    review check_da961abc1585_27 x = .missing ↔ gap check_da961abc1585_27 x :=
  missing_iff check_da961abc1585_27 x
example : tests check_da961abc1585_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淄博市新型墙体材料发展应用与民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d0e5ecd5621
原文节选
第五条（节选）　市、区县人民政府应当加强对新型墙体材料发展应用与民用建筑节能工作的领导，健全新型墙体材料发展应用与建筑节能工作机构和服务体系，推动新型墙体材料与民用建筑节能技术的开发应用。
并列三项任务
-/
def check_9dc7230bb69a_5 : Rule := ⟨"市、区县人民政府", "加强对新型墙体材料发展应用与民用建筑节能工作的领导", "健全新型墙体材料发展应用与建筑节能工作机构和服务体系", ["推动新型墙体材料与民用建筑节能技术的开发应用"]⟩
theorem rule_9dc7230bb69a_5 (x : Record) :
    review check_9dc7230bb69a_5 x = .missing ↔ gap check_9dc7230bb69a_5 x :=
  missing_iff check_9dc7230bb69a_5 x
example : tests check_9dc7230bb69a_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淄博市新型墙体材料发展应用与民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d0e5ecd5621
原文节选
第三十七条（节选）　住房城乡建设行政主管部门应当建立举报制度，受理对违反民用建筑节能法律、法规行为的举报，并依法查处。
并列三项任务
-/
def check_9dc7230bb69a_37 : Rule := ⟨"住房城乡建设行政主管部门", "建立举报制度", "受理对违反民用建筑节能法律、法规行为的举报", ["并依法查处"]⟩
theorem rule_9dc7230bb69a_37 (x : Record) :
    review check_9dc7230bb69a_37 x = .missing ↔ gap check_9dc7230bb69a_37 x :=
  missing_iff check_9dc7230bb69a_37 x
example : tests check_9dc7230bb69a_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淄博市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a179d094810b9
原文节选
第五条（节选）　市、区县人民政府应当建立燃气应急储备制度，组织编制燃气供应应急预案，采取措施提高燃气供应应急保障能力。
并列三项任务
-/
def check_01e3bef050d1_5 : Rule := ⟨"市、区县人民政府", "建立燃气应急储备制度", "组织编制燃气供应应急预案", ["采取措施提高燃气供应应急保障能力"]⟩
theorem rule_01e3bef050d1_5 (x : Record) :
    review check_01e3bef050d1_5 x = .missing ↔ gap check_01e3bef050d1_5 x :=
  missing_iff check_01e3bef050d1_5 x
example : tests check_01e3bef050d1_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文节选
第四条（节选）　区县人民政府应当加强对本行政区域内物业管理工作的组织领导，建立物业管理综合协调工作机制，组织街道办事处、镇人民政府、城市管理以及相关部门、单位，统筹推进物业管理工作，协调解决物业管理重大问题。
并列五项任务
-/
def check_a19fcb1ab656_4 : Rule := ⟨"区县人民政府", "加强对本行政区域内物业管理工作的组织领导", "建立物业管理综合协调工作机制", ["组织街道办事处、镇人民政府、城市管理以及相关部门、单位", "统筹推进物业管理工作", "协调解决物业管理重大问题"]⟩
theorem rule_a19fcb1ab656_4 (x : Record) :
    review check_a19fcb1ab656_4 x = .missing ↔ gap check_a19fcb1ab656_4 x :=
  missing_iff check_a19fcb1ab656_4 x
example : tests check_a19fcb1ab656_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淄博市生活饮用水卫生监督管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712942ee37398a
原文节选
第三条（节选）　市、区县人民政府应当制定扶持政策，加大对农村公共供水事业投入，提升农村生活饮用水安全供水能力，保障农村生活饮用水卫生安全。
并列四项任务
-/
def check_7b057df54041_3 : Rule := ⟨"市、区县人民政府", "制定扶持政策", "加大对农村公共供水事业投入", ["提升农村生活饮用水安全供水能力", "保障农村生活饮用水卫生安全"]⟩
theorem rule_7b057df54041_3 (x : Record) :
    review check_7b057df54041_3 x = .missing ↔ gap check_7b057df54041_3 x :=
  missing_iff check_7b057df54041_3 x
example : tests check_7b057df54041_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淄博市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16674cb6b220d
原文节选
第六条（节选）　人民检察院应当依法履行检察职责，监督纠正诉讼活动中的违法问题，健全检察听证、检调对接、司法救助等制度，加强与人民调解、行政调解衔接联动。
并列四项任务
-/
def check_20d9fd2edc59_6 : Rule := ⟨"人民检察院", "依法履行检察职责", "监督纠正诉讼活动中的违法问题", ["健全检察听证、检调对接、司法救助等制度", "加强与人民调解、行政调解衔接联动"]⟩
theorem rule_20d9fd2edc59_6 (x : Record) :
    review check_20d9fd2edc59_6 x = .missing ↔ gap check_20d9fd2edc59_6 x :=
  missing_iff check_20d9fd2edc59_6 x
example : tests check_20d9fd2edc59_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淄博市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16674cb6b220d
原文节选
第九条（节选）　村（居）民委员会应当健全完善民主议事协商机制，充分发挥村规民约、居民公约规范约束作用，引导村（居）民依法理性表达利益诉求；
并列三项任务
-/
def check_20d9fd2edc59_9 : Rule := ⟨"村（居）民委员会", "健全完善民主议事协商机制", "充分发挥村规民约、居民公约规范约束作用", ["引导村（居）民依法理性表达利益诉求"]⟩
theorem rule_20d9fd2edc59_9 (x : Record) :
    review check_20d9fd2edc59_9 x = .missing ↔ gap check_20d9fd2edc59_9 x :=
  missing_iff check_20d9fd2edc59_9 x
example : tests check_20d9fd2edc59_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淄博市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16674cb6b220d
原文节选
第三十六条（节选）　人民法院应当建立健全诉讼与非诉讼衔接的矛盾纠纷化解机制，推动矛盾纠纷诉前化解。
并列两项任务
-/
def check_20d9fd2edc59_36 : Rule := ⟨"人民法院", "建立健全诉讼与非诉讼衔接的矛盾纠纷化解机制", "推动矛盾纠纷诉前化解", []⟩
theorem rule_20d9fd2edc59_36 (x : Record) :
    review check_20d9fd2edc59_36 x = .missing ↔ gap check_20d9fd2edc59_36 x :=
  missing_iff check_20d9fd2edc59_36 x
example : tests check_20d9fd2edc59_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淄博市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be94fe0580e
原文节选
第六条（节选）　市、区县人民政府应当加强节能工作，实施能源消费总量控制，调整优化产业结构、产品结构和能源消费结构，推动用能单位降低单位产值能耗和单位产品能耗，提高能源利用效率。
并列五项任务
-/
def check_95c5e029e881_6 : Rule := ⟨"市、区县人民政府", "加强节能工作", "实施能源消费总量控制", ["调整优化产业结构、产品结构和能源消费结构", "推动用能单位降低单位产值能耗和单位产品能耗", "提高能源利用效率"]⟩
theorem rule_95c5e029e881_6 (x : Record) :
    review check_95c5e029e881_6 x = .missing ↔ gap check_95c5e029e881_6 x :=
  missing_iff check_95c5e029e881_6 x
example : tests check_95c5e029e881_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淄博市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be94fe0580e
原文节选
第二十条（节选）　市、区县人民政府应当培育节能服务产业，鼓励节能服务机构发展。
并列两项任务
-/
def check_95c5e029e881_20 : Rule := ⟨"市、区县人民政府", "培育节能服务产业", "鼓励节能服务机构发展", []⟩
theorem rule_95c5e029e881_20 (x : Record) :
    review check_95c5e029e881_20 x = .missing ↔ gap check_95c5e029e881_20 x :=
  missing_iff check_95c5e029e881_20 x
example : tests check_95c5e029e881_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淄博市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a18b5d0971730
原文节选
第七条（节选）　居民委员会、村民委员会和物业服务人应当协助组织开展急救知识宣传教育，提高居民急救意识。
并列两项任务
-/
def check_a3808cc90842_7 : Rule := ⟨"居民委员会、村民委员会和物业服务人", "协助组织开展急救知识宣传教育", "提高居民急救意识", []⟩
theorem rule_a3808cc90842_7 (x : Record) :
    review check_a3808cc90842_7 x = .missing ↔ gap check_a3808cc90842_7 x :=
  missing_iff check_a3808cc90842_7 x
example : tests check_a3808cc90842_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淄博市陶瓷琉璃产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f57e61327e64
原文节选
第九条（节选）　市、区县人民政府应当加强对陶瓷琉璃物质与非物质文化资源的保护，构建保护体系，积极开展国家级、省级陶瓷琉璃文化生态保护区申报工作，传承和弘扬本市陶瓷琉璃文化。
并列四项任务
-/
def check_d51f1da6bd51_9 : Rule := ⟨"市、区县人民政府", "加强对陶瓷琉璃物质与非物质文化资源的保护", "构建保护体系", ["积极开展国家级、省级陶瓷琉璃文化生态保护区申报工作", "传承和弘扬本市陶瓷琉璃文化"]⟩
theorem rule_d51f1da6bd51_9 (x : Record) :
    review check_d51f1da6bd51_9 x = .missing ↔ gap check_d51f1da6bd51_9 x :=
  missing_iff check_d51f1da6bd51_9 x
example : tests check_d51f1da6bd51_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淄博市陶瓷琉璃产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f57e61327e64
原文节选
第十六条（节选）　市、区县人民政府应当制定政策措施，支持企业建设智能生产线、智能工厂，加快推进人工智能等信息技术应用于生产、设计、管理、销售、服务等环节，提升企业数智化水平。
并列四项任务
-/
def check_d51f1da6bd51_16 : Rule := ⟨"市、区县人民政府", "制定政策措施", "支持企业建设智能生产线、智能工厂", ["加快推进人工智能等信息技术应用于生产、设计、管理、销售、服务等环节", "提升企业数智化水平"]⟩
theorem rule_d51f1da6bd51_16 (x : Record) :
    review check_d51f1da6bd51_16 x = .missing ↔ gap check_d51f1da6bd51_16 x :=
  missing_iff check_d51f1da6bd51_16 x
example : tests check_d51f1da6bd51_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淄博市陶瓷琉璃产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f57e61327e64
原文节选
第十七条（节选）　市、区县人民政府应当支持陶瓷琉璃企业与高等学校、科研机构开展合作，构建产学研创新联合体；
并列两项任务
-/
def check_d51f1da6bd51_17 : Rule := ⟨"市、区县人民政府", "支持陶瓷琉璃企业与高等学校、科研机构开展合作", "构建产学研创新联合体", []⟩
theorem rule_d51f1da6bd51_17 (x : Record) :
    review check_d51f1da6bd51_17 x = .missing ↔ gap check_d51f1da6bd51_17 x :=
  missing_iff check_d51f1da6bd51_17 x
example : tests check_d51f1da6bd51_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淄博市陶瓷琉璃产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f57e61327e64
原文节选
第二十四条（节选）　市、区县人民政府应当建立健全与陶瓷琉璃产业发展需要相匹配的人才激励机制，制定完善陶瓷琉璃产业人才培养、引进政策。
并列两项任务
-/
def check_d51f1da6bd51_24 : Rule := ⟨"市、区县人民政府", "建立健全与陶瓷琉璃产业发展需要相匹配的人才激励机制", "制定完善陶瓷琉璃产业人才培养、引进政策", []⟩
theorem rule_d51f1da6bd51_24 (x : Record) :
    review check_d51f1da6bd51_24 x = .missing ↔ gap check_d51f1da6bd51_24 x :=
  missing_iff check_d51f1da6bd51_24 x
example : tests check_d51f1da6bd51_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淄博市陶瓷琉璃产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f57e61327e64
原文节选
第二十六条（节选）　市、区县人民政府应当加强陶瓷琉璃知识产权保护，推动建立行政保护与司法保护、政府监管与行业自律、企业自治与社会监督相结合的知识产权保护体系，保障知识产权权利人的合法权益。
并列三项任务
-/
def check_d51f1da6bd51_26 : Rule := ⟨"市、区县人民政府", "加强陶瓷琉璃知识产权保护", "推动建立行政保护与司法保护、政府监管与行业自律、企业自治与社会监督相结合的知识产权保护体系", ["保障知识产权权利人的合法权益"]⟩
theorem rule_d51f1da6bd51_26 (x : Record) :
    review check_d51f1da6bd51_26 x = .missing ↔ gap check_d51f1da6bd51_26 x :=
  missing_iff check_d51f1da6bd51_26 x
example : tests check_d51f1da6bd51_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淄博市黄河水资源节约集约利用办法》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a1263921759f
原文节选
第十一条（节选）　市、区县人民政府应当推广农业节水技术、工艺和设备，发展节水灌溉，建设节水型农业示范区和节水型灌区。
并列三项任务
-/
def check_1dbdd09f77f2_11 : Rule := ⟨"市、区县人民政府", "推广农业节水技术、工艺和设备", "发展节水灌溉", ["建设节水型农业示范区和节水型灌区"]⟩
theorem rule_1dbdd09f77f2_11 (x : Record) :
    review check_1dbdd09f77f2_11 x = .missing ↔ gap check_1dbdd09f77f2_11 x :=
  missing_iff check_1dbdd09f77f2_11 x
example : tests check_1dbdd09f77f2_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淄博市黄河水资源节约集约利用办法》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a1263921759f
原文节选
第十七条（节选）　市、区县人民政府应当建立完善节水表扬奖励、农田灌溉用水精准补贴、价格调节等节水激励机制，推进节水型社会建设。
并列两项任务
-/
def check_1dbdd09f77f2_17 : Rule := ⟨"市、区县人民政府", "建立完善节水表扬奖励、农田灌溉用水精准补贴、价格调节等节水激励机制", "推进节水型社会建设", []⟩
theorem rule_1dbdd09f77f2_17 (x : Record) :
    review check_1dbdd09f77f2_17 x = .missing ↔ gap check_1dbdd09f77f2_17 x :=
  missing_iff check_1dbdd09f77f2_17 x
example : tests check_1dbdd09f77f2_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
