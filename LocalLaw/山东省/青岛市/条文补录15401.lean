import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《青岛市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62887b3a090c
原文节选
第十一条（节选）　下列情形不应当作为代表建议、批评和意见提出：(一)涉及解决代表本人及其亲属个人问题的；(二)代表本人的或者代转人民群众的申诉、控告和检举类来信的；(三)涉及国家监察机关、审判机关、检察机关依法处理的具体案件的；(四)属于学术探讨、产品推介的；(五)没有实际内容的；(六)其他不应当作为代表建议、批评和意见的。
连续编号分项核对·列举事项的分项归属
-/
def check_7c242b95790f_11 : Rule :=
  ⟨"下列情形不应当作为代表建议、批评和意见提出：", .candidate, ["涉及解决代表本人及其亲属个人问题的", "代表本人的或者代转人民群众的申诉、控告和检举类来信的", "涉及国家监察机关、审判机关、检察机关依法处理的具体案件的", "属于学术探讨、产品推介的", "没有实际内容的", "其他不应当作为代表建议、批评和意见的"]⟩
theorem rule_7c242b95790f_11 (e : Evidence) :
    confirmed check_7c242b95790f_11 e = true ↔ e.sameCase = true ∧ e.common check_7c242b95790f_11.head = .yes ∧
      (∃ s ∈ check_7c242b95790f_11.items, matched check_7c242b95790f_11 e s = true) ∧
      (requiresAll check_7c242b95790f_11.mode = true → ∀ s ∈ check_7c242b95790f_11.items, accounted check_7c242b95790f_11 e s = true) :=
  confirmed_iff check_7c242b95790f_11 e
set_option maxRecDepth 4096 in
example : tests check_7c242b95790f_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青岛市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2d2c01210
原文节选
第十一条（节选）　下列事项,须经农村集体经济组织成员大会或成员代表大会讨论通过:(一)农村集体经济组织年度财务收支预、决算方案;(二)农村集体经济组织成员依法承担的费用和劳务预、决算方案;(三)农村集体资产经营方式的确定和重大变更;(四)重大投资事项;(五)年度收益分配方案;(六)主要资产的处置和其他重大事项。
连续编号分项核对·列举事项的分项归属
-/
def check_1673aa77b109_11 : Rule :=
  ⟨"下列事项,须经农村集体经济组织成员大会或成员代表大会讨论通过:", .candidate, ["农村集体经济组织年度财务收支预、决算方案", "农村集体经济组织成员依法承担的费用和劳务预、决算方案", "农村集体资产经营方式的确定和重大变更", "重大投资事项", "年度收益分配方案", "主要资产的处置和其他重大事项"]⟩
theorem rule_1673aa77b109_11 (e : Evidence) :
    confirmed check_1673aa77b109_11 e = true ↔ e.sameCase = true ∧ e.common check_1673aa77b109_11.head = .yes ∧
      (∃ s ∈ check_1673aa77b109_11.items, matched check_1673aa77b109_11 e s = true) ∧
      (requiresAll check_1673aa77b109_11.mode = true → ∀ s ∈ check_1673aa77b109_11.items, accounted check_1673aa77b109_11 e s = true) :=
  confirmed_iff check_1673aa77b109_11 e
set_option maxRecDepth 4096 in
example : tests check_1673aa77b109_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青岛市历史建筑和传统风貌建筑保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635273ea024f6
原文节选
第九条（节选）　建成五十年以上，未登记为不可移动文物的建筑物、构筑物，具备下列条件之一的，可以认定为历史建筑：（一）与重要历史事件、历史名人相关联，在城市发展与建设史或者某一行业发展史上有代表性等突出的历史文化价值；（二）反映一定时期典型的建筑设计风格，建筑样式与细部等具有一定的建筑艺术价值；（三）建筑材料、结构、施工技术反映当时的建筑工程技术或者科技水平，建筑形体组合或者空间布局在一定时期具有先进性，体现一定的科学技术价值。
连续编号分项核对·择一事由的触发
-/
def check_be1e75f810e4_9 : Rule :=
  ⟨"建成五十年以上，未登记为不可移动文物的建筑物、构筑物，具备下列条件之一的，可以认定为历史建筑：", .reason, ["与重要历史事件、历史名人相关联，在城市发展与建设史或者某一行业发展史上有代表性等突出的历史文化价值", "反映一定时期典型的建筑设计风格，建筑样式与细部等具有一定的建筑艺术价值", "建筑材料、结构、施工技术反映当时的建筑工程技术或者科技水平，建筑形体组合或者空间布局在一定时期具有先进性，体现一定的科学技术价值"]⟩
theorem rule_be1e75f810e4_9 (e : Evidence) :
    confirmed check_be1e75f810e4_9 e = true ↔ e.sameCase = true ∧ e.common check_be1e75f810e4_9.head = .yes ∧
      (∃ s ∈ check_be1e75f810e4_9.items, matched check_be1e75f810e4_9 e s = true) ∧
      (requiresAll check_be1e75f810e4_9.mode = true → ∀ s ∈ check_be1e75f810e4_9.items, accounted check_be1e75f810e4_9 e s = true) :=
  confirmed_iff check_be1e75f810e4_9 e
set_option maxRecDepth 4096 in
example : tests check_be1e75f810e4_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青岛市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128473a0c064f
原文节选
第二条（节选）　本条例所称地名，包括：(一)山、河、海、岛、滩、岬角、海湾、水道、地形区等自然地理实体名称；(二)市、区、县级市、街道办事处、乡（镇）等行政区划名称；(三)城镇、居民区、自然村、楼群(含楼、门号码)、建筑物等居民地名称；(四)工业园区、开发区等名称；(五)城市道路、人行和车行立交工程、隧道、广场等市政设施名称;(六)公园、风景旅游区、自然保护区、名胜古迹、纪念地等名称；(七)各专业部门使用的具有地名意义的台、站、港、场等名称。
连续编号分项核对·列举事项的分项归属
-/
def check_757790bf5f3e_2 : Rule :=
  ⟨"本条例所称地名，包括：", .candidate, ["山、河、海、岛、滩、岬角、海湾、水道、地形区等自然地理实体名称", "市、区、县级市、街道办事处、乡（镇）等行政区划名称", "城镇、居民区、自然村、楼群(含楼、门号码)、建筑物等居民地名称", "工业园区、开发区等名称", "城市道路、人行和车行立交工程、隧道、广场等市政设施名称", "公园、风景旅游区、自然保护区、名胜古迹、纪念地等名称", "各专业部门使用的具有地名意义的台、站、港、场等名称"]⟩
theorem rule_757790bf5f3e_2 (e : Evidence) :
    confirmed check_757790bf5f3e_2 e = true ↔ e.sameCase = true ∧ e.common check_757790bf5f3e_2.head = .yes ∧
      (∃ s ∈ check_757790bf5f3e_2.items, matched check_757790bf5f3e_2 e s = true) ∧
      (requiresAll check_757790bf5f3e_2.mode = true → ∀ s ∈ check_757790bf5f3e_2.items, accounted check_757790bf5f3e_2 e s = true) :=
  confirmed_iff check_757790bf5f3e_2 e
set_option maxRecDepth 4096 in
example : tests check_757790bf5f3e_2 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青岛市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128473a0c064f
原文节选
第十九条（节选）　地名标志按下列规定分别由有关部门和单位负责设置、维护和更新，由地名主管部门负责监督、检查：(一)行政区划界碑标志由民政部门负责；(二)城市道路路名牌由市政部门负责；(三)楼、门号码牌由公安部门负责；(四)街道办事处、乡（镇）、自然村等地名标志由街道办事处、乡（镇）人民政府负责；(五)其他地名标志由各有关部门和单位负责。
连续编号分项核对·列举事项的分项归属
-/
def check_757790bf5f3e_19 : Rule :=
  ⟨"地名标志按下列规定分别由有关部门和单位负责设置、维护和更新，由地名主管部门负责监督、检查：", .candidate, ["行政区划界碑标志由民政部门负责", "城市道路路名牌由市政部门负责", "楼、门号码牌由公安部门负责", "街道办事处、乡（镇）、自然村等地名标志由街道办事处、乡（镇）人民政府负责", "其他地名标志由各有关部门和单位负责"]⟩
theorem rule_757790bf5f3e_19 (e : Evidence) :
    confirmed check_757790bf5f3e_19 e = true ↔ e.sameCase = true ∧ e.common check_757790bf5f3e_19.head = .yes ∧
      (∃ s ∈ check_757790bf5f3e_19.items, matched check_757790bf5f3e_19 e s = true) ∧
      (requiresAll check_757790bf5f3e_19.mode = true → ∀ s ∈ check_757790bf5f3e_19.items, accounted check_757790bf5f3e_19 e s = true) :=
  confirmed_iff check_757790bf5f3e_19 e
set_option maxRecDepth 4096 in
example : tests check_757790bf5f3e_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青岛市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128231542651e
原文节选
第二十七条（节选）　城市公共客运汽车驾驶员和乘务员（以下简称驾乘人员）在营运服务时应当遵守下列规定:（一）着装整洁,文明驾驶,遵守客运服务质量要求;（二）按照规定的营运线路、站点运行和停靠,不得无故拒载、中途逐客、站外揽客;（三）按照核定的运价标准收费,出具符合规定的车票凭证,不得拒绝或者歧视按照规定免费或者优惠乘车的乘客;（四）按照规定报清线路名称、车辆行驶方向和停靠站点名称;设置电子报站设施的,应当正确使用电子报站设施;（五）保持车辆整洁卫生,按照规定集中处理废弃物,不得在车厢内吸烟;（六）车辆发生故障或者事故中途停驶,安排乘客免费乘坐同线其他车辆;（七）为老、幼、病、残、孕和携带婴幼儿的乘客提供必要的帮助;（八）发现车内违法行为,及时报警或者将车辆就近驶往公安机关处理;遇乘客因伤病紧急求救情形时,及时送入医院。
连续编号分项核对·列举事项的分项归属
-/
def check_aad1d9883f2f_27 : Rule :=
  ⟨"城市公共客运汽车驾驶员和乘务员（以下简称驾乘人员）在营运服务时应当遵守下列规定:", .candidate, ["着装整洁,文明驾驶,遵守客运服务质量要求", "按照规定的营运线路、站点运行和停靠,不得无故拒载、中途逐客、站外揽客", "按照核定的运价标准收费,出具符合规定的车票凭证,不得拒绝或者歧视按照规定免费或者优惠乘车的乘客", "按照规定报清线路名称、车辆行驶方向和停靠站点名称;设置电子报站设施的,应当正确使用电子报站设施", "保持车辆整洁卫生,按照规定集中处理废弃物,不得在车厢内吸烟", "车辆发生故障或者事故中途停驶,安排乘客免费乘坐同线其他车辆", "为老、幼、病、残、孕和携带婴幼儿的乘客提供必要的帮助", "发现车内违法行为,及时报警或者将车辆就近驶往公安机关处理;遇乘客因伤病紧急求救情形时,及时送入医院"]⟩
theorem rule_aad1d9883f2f_27 (e : Evidence) :
    confirmed check_aad1d9883f2f_27 e = true ↔ e.sameCase = true ∧ e.common check_aad1d9883f2f_27.head = .yes ∧
      (∃ s ∈ check_aad1d9883f2f_27.items, matched check_aad1d9883f2f_27 e s = true) ∧
      (requiresAll check_aad1d9883f2f_27.mode = true → ∀ s ∈ check_aad1d9883f2f_27.items, accounted check_aad1d9883f2f_27 e s = true) :=
  confirmed_iff check_aad1d9883f2f_27 e
set_option maxRecDepth 4096 in
example : tests check_aad1d9883f2f_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青岛市城市公有房产管理暂行办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128479ed806b4
原文节选
第二十二条（节选）　房产出租单位，应承担下列义务：(一)按合同规定的时间，将房屋交给承租人使用；(二)保证房屋的正常使用和安全；(三)调解承租人之间的房屋纠纷；(四)听取和答复承租人对有关房屋问题的咨询。
连续编号分项核对·列举事项的分项归属
-/
def check_4b8f453a6c21_22 : Rule :=
  ⟨"房产出租单位，应承担下列义务：", .candidate, ["按合同规定的时间，将房屋交给承租人使用", "保证房屋的正常使用和安全", "调解承租人之间的房屋纠纷", "听取和答复承租人对有关房屋问题的咨询"]⟩
theorem rule_4b8f453a6c21_22 (e : Evidence) :
    confirmed check_4b8f453a6c21_22 e = true ↔ e.sameCase = true ∧ e.common check_4b8f453a6c21_22.head = .yes ∧
      (∃ s ∈ check_4b8f453a6c21_22.items, matched check_4b8f453a6c21_22 e s = true) ∧
      (requiresAll check_4b8f453a6c21_22.mode = true → ∀ s ∈ check_4b8f453a6c21_22.items, accounted check_4b8f453a6c21_22 e s = true) :=
  confirmed_iff check_4b8f453a6c21_22 e
set_option maxRecDepth 4096 in
example : tests check_4b8f453a6c21_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青岛市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdf60d35f66
原文节选
第三十一条（节选）　迁移、砍伐树木，按照下列权限审批：（一）市区一处迁移或者砍伐三株以下且胸径不足十厘米的树木，由区城市园林绿化行政主管部门审批，报市城市园林绿化行政主管部门备案；一处迁移、砍伐四株以上二十株以下或者胸径十厘米以上的树木，经区城市园林绿化行政主管部门审核后，报市城市园林绿化行政主管部门审批；一处迁移、砍伐二十一株以上的树木，经市城市园林绿化行政主管部门审核后，报市人民政府批准；（二）县级市一处迁移或者砍伐十株以下且胸径不足三十厘米的树木，由所在市城市园林绿化行政主管部门审批；一处迁移、砍伐十一株以上或者胸径三十厘米以上的树木，经所在市城市园林绿化行政主管部门审核后，报本级人民政府批准。
连续编号分项核对·列举事项的分项归属
-/
def check_12abdb80a507_31 : Rule :=
  ⟨"迁移、砍伐树木，按照下列权限审批：", .candidate, ["市区一处迁移或者砍伐三株以下且胸径不足十厘米的树木，由区城市园林绿化行政主管部门审批，报市城市园林绿化行政主管部门备案；一处迁移、砍伐四株以上二十株以下或者胸径十厘米以上的树木，经区城市园林绿化行政主管部门审核后，报市城市园林绿化行政主管部门审批；一处迁移、砍伐二十一株以上的树木，经市城市园林绿化行政主管部门审核后，报市人民政府批准", "县级市一处迁移或者砍伐十株以下且胸径不足三十厘米的树木，由所在市城市园林绿化行政主管部门审批；一处迁移、砍伐十一株以上或者胸径三十厘米以上的树木，经所在市城市园林绿化行政主管部门审核后，报本级人民政府批准"]⟩
theorem rule_12abdb80a507_31 (e : Evidence) :
    confirmed check_12abdb80a507_31 e = true ↔ e.sameCase = true ∧ e.common check_12abdb80a507_31.head = .yes ∧
      (∃ s ∈ check_12abdb80a507_31.items, matched check_12abdb80a507_31 e s = true) ∧
      (requiresAll check_12abdb80a507_31.mode = true → ∀ s ∈ check_12abdb80a507_31.items, accounted check_12abdb80a507_31 e s = true) :=
  confirmed_iff check_12abdb80a507_31 e
set_option maxRecDepth 4096 in
example : tests check_12abdb80a507_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青岛市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf44c4f71fe
原文节选
第二十七条（节选）　对有下列行为之一的,由市节水办或区(市)节水行政主管部门视情节轻重,给予警告、责令改正的处理,可并处五百元至五千元罚款:(一)对居民用水实行包费制的;(二)用水统计制度不健全,不及时报送节约用水报表、资料的;(三)未按规定安装、使用、维护、更换计量器具的;(四)对用水设施不及时维修,造成跑水、漏水的;(五)倒卖城市公共供水的;(六)卫生冲刷(含洗车)、建筑材料浸泡不使用容器或未采取其他节水措施的;(七)设备冷却水直接排放的;(八)非消防启用消火栓的;(九)无计划指标用水的。
连续编号分项核对·择一事由的触发
-/
def check_4d2331ec7b76_27 : Rule :=
  ⟨"对有下列行为之一的,由市节水办或区(市)节水行政主管部门视情节轻重,给予警告、责令改正的处理,可并处五百元至五千元罚款:", .reason, ["对居民用水实行包费制的", "用水统计制度不健全,不及时报送节约用水报表、资料的", "未按规定安装、使用、维护、更换计量器具的", "对用水设施不及时维修,造成跑水、漏水的", "倒卖城市公共供水的", "卫生冲刷(含洗车)、建筑材料浸泡不使用容器或未采取其他节水措施的", "设备冷却水直接排放的", "非消防启用消火栓的", "无计划指标用水的"]⟩
theorem rule_4d2331ec7b76_27 (e : Evidence) :
    confirmed check_4d2331ec7b76_27 e = true ↔ e.sameCase = true ∧ e.common check_4d2331ec7b76_27.head = .yes ∧
      (∃ s ∈ check_4d2331ec7b76_27.items, matched check_4d2331ec7b76_27 e s = true) ∧
      (requiresAll check_4d2331ec7b76_27.mode = true → ∀ s ∈ check_4d2331ec7b76_27.items, accounted check_4d2331ec7b76_27 e s = true) :=
  confirmed_iff check_4d2331ec7b76_27 e
set_option maxRecDepth 4096 in
example : tests check_4d2331ec7b76_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青岛市审计监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe05dab703d
原文节选
第四十四条（节选）　审计机关在审计中发现的下列问题和事项，应当采用专题报告等方式向本级人民政府报告：（一）涉嫌重大违法违纪的;（二）严重违反财政收支、财务收支规定的；（三）关系重大经济安全和信息安全的;（四）严重影响社会公共利益的;（五）其他重大问题和事项。
连续编号分项核对·列举事项的分项归属
-/
def check_f4da8b1917eb_44 : Rule :=
  ⟨"审计机关在审计中发现的下列问题和事项，应当采用专题报告等方式向本级人民政府报告：", .candidate, ["涉嫌重大违法违纪的", "严重违反财政收支、财务收支规定的", "关系重大经济安全和信息安全的", "严重影响社会公共利益的", "其他重大问题和事项"]⟩
theorem rule_f4da8b1917eb_44 (e : Evidence) :
    confirmed check_f4da8b1917eb_44 e = true ↔ e.sameCase = true ∧ e.common check_f4da8b1917eb_44.head = .yes ∧
      (∃ s ∈ check_f4da8b1917eb_44.items, matched check_f4da8b1917eb_44 e s = true) ∧
      (requiresAll check_f4da8b1917eb_44.mode = true → ∀ s ∈ check_f4da8b1917eb_44.items, accounted check_f4da8b1917eb_44 e s = true) :=
  confirmed_iff check_f4da8b1917eb_44 e
set_option maxRecDepth 4096 in
example : tests check_f4da8b1917eb_44 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青岛市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d54b1ea92185d
原文节选
第十八条（节选）　从事出租汽车经营的车辆，应当符合下列条件:（一）在本市行政区域内登记的七座以及七座以下乘用车，巡游车车辆使用性质登记为出租客运，网约车车辆使用性质登记为预约出租客运；（二）车辆技术性能符合营运安全相关标准，车辆具体标准和营运要求符合市交通运输主管部门的规定；（三）安装符合标准的具有行驶记录、应急报警等功能的车载智能终端，并按照要求接入行业监管平台；（四）巡游车所在企业取得经营许可，车辆所有人持有相应车辆经营权，车身标明企业名称和行业徽标，喷涂规定的车身颜色，安装巡游车专用设施设备和营运标志；（五）法律、法规规定的其他条件。
连续编号分项核对·逐项要求的履行记录
-/
def check_ad6801cd932a_18 : Rule :=
  ⟨"从事出租汽车经营的车辆，应当符合下列条件:", .duty, ["在本市行政区域内登记的七座以及七座以下乘用车，巡游车车辆使用性质登记为出租客运，网约车车辆使用性质登记为预约出租客运", "车辆技术性能符合营运安全相关标准，车辆具体标准和营运要求符合市交通运输主管部门的规定", "安装符合标准的具有行驶记录、应急报警等功能的车载智能终端，并按照要求接入行业监管平台", "巡游车所在企业取得经营许可，车辆所有人持有相应车辆经营权，车身标明企业名称和行业徽标，喷涂规定的车身颜色，安装巡游车专用设施设备和营运标志", "法律、法规规定的其他条件"]⟩
theorem rule_ad6801cd932a_18 (e : Evidence) :
    confirmed check_ad6801cd932a_18 e = true ↔ e.sameCase = true ∧ e.common check_ad6801cd932a_18.head = .yes ∧
      (∃ s ∈ check_ad6801cd932a_18.items, matched check_ad6801cd932a_18 e s = true) ∧
      (requiresAll check_ad6801cd932a_18.mode = true → ∀ s ∈ check_ad6801cd932a_18.items, accounted check_ad6801cd932a_18 e s = true) :=
  confirmed_iff check_ad6801cd932a_18 e
set_option maxRecDepth 4096 in
example : tests check_ad6801cd932a_18 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《青岛市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d54b1ea92185d
原文节选
第二十五条（节选）　出租汽车驾驶员应当在营运中遵守下列规定:（一）随车携带道路运输证和驾驶员从业资格证，按照规定办理使用服务监督卡；（二）安全行车，服务规范，衣着整洁，举止文明；（三）保持车辆技术状况良好、车容整洁；（四）保持车辆设施设备、标志正常使用；（五）在每年的七月一日至九月三十日期间和十二月一日至次年三月三十一日期间，按照乘客要求使用空调；（六）按照规定标准和方式收取车费；（七）在机场、车站、港口等客流集散地服从调度管理，按序营运；（八）按照规定参加教育培训，发生道路交通安全事故及时报告；（九）配合相关部门监督检查、调查，及时履行处理决定；（十）发现乘客遗失物品主动归还失主，难以确定失主的，应当在二十四小时内交给出租汽车经营者或者公安机关。
连续编号分项核对·逐项要求的履行记录
-/
def check_ad6801cd932a_25 : Rule :=
  ⟨"出租汽车驾驶员应当在营运中遵守下列规定:", .duty, ["随车携带道路运输证和驾驶员从业资格证，按照规定办理使用服务监督卡", "安全行车，服务规范，衣着整洁，举止文明", "保持车辆技术状况良好、车容整洁", "保持车辆设施设备、标志正常使用", "在每年的七月一日至九月三十日期间和十二月一日至次年三月三十一日期间，按照乘客要求使用空调", "按照规定标准和方式收取车费", "在机场、车站、港口等客流集散地服从调度管理，按序营运", "按照规定参加教育培训，发生道路交通安全事故及时报告", "配合相关部门监督检查、调查，及时履行处理决定", "发现乘客遗失物品主动归还失主，难以确定失主的，应当在二十四小时内交给出租汽车经营者或者公安机关"]⟩
theorem rule_ad6801cd932a_25 (e : Evidence) :
    confirmed check_ad6801cd932a_25 e = true ↔ e.sameCase = true ∧ e.common check_ad6801cd932a_25.head = .yes ∧
      (∃ s ∈ check_ad6801cd932a_25.items, matched check_ad6801cd932a_25 e s = true) ∧
      (requiresAll check_ad6801cd932a_25.mode = true → ∀ s ∈ check_ad6801cd932a_25.items, accounted check_ad6801cd932a_25 e s = true) :=
  confirmed_iff check_ad6801cd932a_25 e
set_option maxRecDepth 4096 in
example : tests check_ad6801cd932a_25 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《青岛市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
原文节选
第十一条（节选）　市容和环境卫生责任区、责任人按照以下规定确定：（一）城市道路、河道以及过街天桥、地下通道等市政设施，由区（市）相关主管部门确定的专业作业单位负责；（二）街巷，由所在地街道办事处、镇人民政府负责；（三）国家机关、团体、企业、事业等单位的管理区域，由本单位负责；（四）商品交易市场、会展场所、便民摊点群，由开办单位或者经营管理单位负责，临街门店由经营者负责；（五）机场、车站、隧道、轨道交通设施、停车场、公园、广场、景区等公共场所，由经营管理单位负责；（六）储备土地由管护单位负责，待建土地由土地使用权人负责，建设工地由建设单位负责，其中，建设工地施工期间由施工单位负责；（七）有海域使用权人的港口、码头、海水浴场、滩涂以及其他沿海各类设施，由经营管理单位或者个人负责，公共区域近海岸边、滩涂由区（市）人民政府确定的市容和环境卫生主管部门或者街道办事处、镇人民政府负责；（八）居民住宅区，由居民委托物业服务企业负责；未实行物业管理的居民住宅区，由街道办事处、镇人民政府负责。
连续编号分项核对·列举事项的分项归属
-/
def check_eabe4aa2086b_11 : Rule :=
  ⟨"市容和环境卫生责任区、责任人按照以下规定确定：", .candidate, ["城市道路、河道以及过街天桥、地下通道等市政设施，由区（市）相关主管部门确定的专业作业单位负责", "街巷，由所在地街道办事处、镇人民政府负责", "国家机关、团体、企业、事业等单位的管理区域，由本单位负责", "商品交易市场、会展场所、便民摊点群，由开办单位或者经营管理单位负责，临街门店由经营者负责", "机场、车站、隧道、轨道交通设施、停车场、公园、广场、景区等公共场所，由经营管理单位负责", "储备土地由管护单位负责，待建土地由土地使用权人负责，建设工地由建设单位负责，其中，建设工地施工期间由施工单位负责", "有海域使用权人的港口、码头、海水浴场、滩涂以及其他沿海各类设施，由经营管理单位或者个人负责，公共区域近海岸边、滩涂由区（市）人民政府确定的市容和环境卫生主管部门或者街道办事处、镇人民政府负责", "居民住宅区，由居民委托物业服务企业负责；未实行物业管理的居民住宅区，由街道办事处、镇人民政府负责"]⟩
theorem rule_eabe4aa2086b_11 (e : Evidence) :
    confirmed check_eabe4aa2086b_11 e = true ↔ e.sameCase = true ∧ e.common check_eabe4aa2086b_11.head = .yes ∧
      (∃ s ∈ check_eabe4aa2086b_11.items, matched check_eabe4aa2086b_11 e s = true) ∧
      (requiresAll check_eabe4aa2086b_11.mode = true → ∀ s ∈ check_eabe4aa2086b_11.items, accounted check_eabe4aa2086b_11 e s = true) :=
  confirmed_iff check_eabe4aa2086b_11 e
set_option maxRecDepth 4096 in
example : tests check_eabe4aa2086b_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青岛市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e5f533eb
原文节选
第十六条（节选）　提倡在下列公益事业中开展志愿服务:（一）帮助困难的社会群体和个人;（二）环境保护、灾害救助;（三）教育、科学、文化、卫生、体育事业;（四）社区服务、大型社会活动;（五）其他社会公共和福利事业。
连续编号分项核对·列举事项的分项归属
-/
def check_7c01f934b1eb_16 : Rule :=
  ⟨"提倡在下列公益事业中开展志愿服务:", .candidate, ["帮助困难的社会群体和个人", "环境保护、灾害救助", "教育、科学、文化、卫生、体育事业", "社区服务、大型社会活动", "其他社会公共和福利事业"]⟩
theorem rule_7c01f934b1eb_16 (e : Evidence) :
    confirmed check_7c01f934b1eb_16 e = true ↔ e.sameCase = true ∧ e.common check_7c01f934b1eb_16.head = .yes ∧
      (∃ s ∈ check_7c01f934b1eb_16.items, matched check_7c01f934b1eb_16 e s = true) ∧
      (requiresAll check_7c01f934b1eb_16.mode = true → ∀ s ∈ check_7c01f934b1eb_16.items, accounted check_7c01f934b1eb_16 e s = true) :=
  confirmed_iff check_7c01f934b1eb_16 e
set_option maxRecDepth 4096 in
example : tests check_7c01f934b1eb_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青岛市房屋使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e1811fbc
原文节选
第三十六条（节选）　权利人、利害关系人可以通过房屋使用安全管理信息系统查询下列房屋安全信息：（一）房屋安全鉴定情况；（二）危险房屋治理情况；（三）白蚁预防处理情况；（四）房屋装修涉及结构改动情况；（五）相关执法部门查处的房屋使用安全违法行为情况。
连续编号分项核对·列举事项的分项归属
-/
def check_967f3f687f43_36 : Rule :=
  ⟨"权利人、利害关系人可以通过房屋使用安全管理信息系统查询下列房屋安全信息：", .candidate, ["房屋安全鉴定情况", "危险房屋治理情况", "白蚁预防处理情况", "房屋装修涉及结构改动情况", "相关执法部门查处的房屋使用安全违法行为情况"]⟩
theorem rule_967f3f687f43_36 (e : Evidence) :
    confirmed check_967f3f687f43_36 e = true ↔ e.sameCase = true ∧ e.common check_967f3f687f43_36.head = .yes ∧
      (∃ s ∈ check_967f3f687f43_36.items, matched check_967f3f687f43_36 e s = true) ∧
      (requiresAll check_967f3f687f43_36.mode = true → ∀ s ∈ check_967f3f687f43_36.items, accounted check_967f3f687f43_36 e s = true) :=
  confirmed_iff check_967f3f687f43_36 e
set_option maxRecDepth 4096 in
example : tests check_967f3f687f43_36 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青岛市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0
原文节选
第六十一条（节选）　政府有关部门应当按照各自职责和下列规定，做好旅游市场监督管理工作：（一）文化和旅游主管部门负责对旅游市场经营进行行业监督管理，依法对旅行社、导游、旅游住宿业进行监督管理；（二）市场监管部门负责对特种设备、食品安全进行监督管理，依法查处不正当竞争、价格收费违法行为；（三）交通运输主管部门负责对海上旅游客运行业以及旅游客运车辆、出租汽车进行监督管理；（四）城市管理部门负责对海水浴场、景区等场所周边的市容环境卫生进行监督管理；（五）海洋发展部门负责对旅游海域、无居民海岛、休闲海钓船舶等进行监督管理；（六）体育行政部门负责对高危险性体育项目、海上旅游运动船艇以及滑翔伞、动力伞、航空模型等体育赛事活动进行监督管理。
连续编号分项核对·列举事项的分项归属
-/
def check_bf7935d78eee_61 : Rule :=
  ⟨"政府有关部门应当按照各自职责和下列规定，做好旅游市场监督管理工作：", .candidate, ["文化和旅游主管部门负责对旅游市场经营进行行业监督管理，依法对旅行社、导游、旅游住宿业进行监督管理", "市场监管部门负责对特种设备、食品安全进行监督管理，依法查处不正当竞争、价格收费违法行为", "交通运输主管部门负责对海上旅游客运行业以及旅游客运车辆、出租汽车进行监督管理", "城市管理部门负责对海水浴场、景区等场所周边的市容环境卫生进行监督管理", "海洋发展部门负责对旅游海域、无居民海岛、休闲海钓船舶等进行监督管理", "体育行政部门负责对高危险性体育项目、海上旅游运动船艇以及滑翔伞、动力伞、航空模型等体育赛事活动进行监督管理"]⟩
theorem rule_bf7935d78eee_61 (e : Evidence) :
    confirmed check_bf7935d78eee_61 e = true ↔ e.sameCase = true ∧ e.common check_bf7935d78eee_61.head = .yes ∧
      (∃ s ∈ check_bf7935d78eee_61.items, matched check_bf7935d78eee_61 e s = true) ∧
      (requiresAll check_bf7935d78eee_61.mode = true → ∀ s ∈ check_bf7935d78eee_61.items, accounted check_bf7935d78eee_61 e s = true) :=
  confirmed_iff check_bf7935d78eee_61 e
set_option maxRecDepth 4096 in
example : tests check_bf7935d78eee_61 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青岛市税收征收协助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03a562ffc
原文节选
第十七条（节选）　税务机关可以根据有利于税收征收和方便纳税的原则，将下列零星分散的税收依法委托有关单位代征：（一）城市社区和农村的零散税收；（二）零散建筑施工、房屋租赁、装饰装修业税收；（三）福利彩票、体育彩票业税收；（四）商业性的文艺演出、体育比赛税收；（五）银行借贷合同税收；（六）建筑用砂、建筑石料、粘土等资源税税收；（七）其他可以实行委托代征的税收。
连续编号分项核对·列举事项的分项归属
-/
def check_d320533aa587_17 : Rule :=
  ⟨"税务机关可以根据有利于税收征收和方便纳税的原则，将下列零星分散的税收依法委托有关单位代征：", .candidate, ["城市社区和农村的零散税收", "零散建筑施工、房屋租赁、装饰装修业税收", "福利彩票、体育彩票业税收", "商业性的文艺演出、体育比赛税收", "银行借贷合同税收", "建筑用砂、建筑石料、粘土等资源税税收", "其他可以实行委托代征的税收"]⟩
theorem rule_d320533aa587_17 (e : Evidence) :
    confirmed check_d320533aa587_17 e = true ↔ e.sameCase = true ∧ e.common check_d320533aa587_17.head = .yes ∧
      (∃ s ∈ check_d320533aa587_17.items, matched check_d320533aa587_17 e s = true) ∧
      (requiresAll check_d320533aa587_17.mode = true → ∀ s ∈ check_d320533aa587_17.items, accounted check_d320533aa587_17 e s = true) :=
  confirmed_iff check_d320533aa587_17 e
set_option maxRecDepth 4096 in
example : tests check_d320533aa587_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
