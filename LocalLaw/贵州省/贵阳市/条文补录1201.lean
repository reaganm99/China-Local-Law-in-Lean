import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《贵阳市产业工人队伍服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060d399bd0189
原文节选
第十一条（节选）　职工教育经费的提取与使用情况应当每年向本企业职工代表大会或者职工大会报告。
逐年办理
-/
def check_4877aba88b40_11 : Rule := ⟨.period, "职工教育经费的提取与使用情况", "每年", "向本企业职工代表大会或者职工大会报告"⟩
theorem rule_4877aba88b40_11 (e : Evidence) :
    review check_4877aba88b40_11 e = .complete ↔ fulfilled check_4877aba88b40_11 e :=
  complete_iff check_4877aba88b40_11 e
example : tests check_4877aba88b40_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵阳市人民防空工程建设管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d0f4d77970
原文节选
第十条（节选）　人民防空主管部门应当定期向社会公布易地建设费的收取、使用情况。
周期办理
-/
def check_c198bf5948d9_10 : Rule := ⟨.period, "人民防空主管部门", "定期", "向社会公布易地建设费的收取、使用情况"⟩
theorem rule_c198bf5948d9_10 (e : Evidence) :
    review check_c198bf5948d9_10 e = .complete ↔ fulfilled check_c198bf5948d9_10 e :=
  complete_iff check_c198bf5948d9_10 e
example : tests check_c198bf5948d9_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵阳市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c2a96db3410
原文节选
第三十二条（节选）　村（居）民委员会、业主委员会和物业服务人等，发现租赁住房存在安全隐患的，应当及时督促租赁当事人或者实际居住人整改，
及时办理
-/
def check_ced654bb83db_32 : Rule := ⟨.time, "村（居）民委员会、业主委员会和物业服务人等，发现租赁住房存在安全隐患的，", "及时", "督促租赁当事人或者实际居住人整改"⟩
theorem rule_ced654bb83db_32 (e : Evidence) :
    review check_ced654bb83db_32 e = .complete ↔ fulfilled check_ced654bb83db_32 e :=
  complete_iff check_ced654bb83db_32 e
example : tests check_ced654bb83db_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵阳市公园和绿化广场管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655d9d561d85
原文节选
第十条（节选）　园林绿化主管部门应当定期组织游乐设施安全检测、评估。
周期办理
-/
def check_6ed1ba1ef240_10 : Rule := ⟨.period, "园林绿化主管部门", "定期", "组织游乐设施安全检测、评估"⟩
theorem rule_6ed1ba1ef240_10 (e : Evidence) :
    review check_6ed1ba1ef240_10 e = .complete ↔ fulfilled check_6ed1ba1ef240_10 e :=
  complete_iff check_6ed1ba1ef240_10 e
example : tests check_6ed1ba1ef240_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵阳市公园和绿化广场管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655d9d561d85
原文节选
第十一条（节选）　园林绿化主管部门应当向社会公布公园、绿化广场名录、界址。
社会公开
-/
def check_6ed1ba1ef240_11 : Rule := ⟨.publicNotice, "园林绿化主管部门", "向社会", "公布公园、绿化广场名录、界址"⟩
theorem rule_6ed1ba1ef240_11 (e : Evidence) :
    review check_6ed1ba1ef240_11 e = .complete ↔ fulfilled check_6ed1ba1ef240_11 e :=
  complete_iff check_6ed1ba1ef240_11 e
example : tests check_6ed1ba1ef240_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵阳市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b871f65c75c0d
原文节选
第十条（节选）　农村公路验收合格的，应当及时列入农村公路养护计划，
及时办理
-/
def check_a64842f22181_10 : Rule := ⟨.time, "农村公路验收合格的，", "及时", "列入农村公路养护计划"⟩
theorem rule_a64842f22181_10 (e : Evidence) :
    review check_a64842f22181_10 e = .complete ↔ fulfilled check_a64842f22181_10 e :=
  complete_iff check_a64842f22181_10 e
example : tests check_a64842f22181_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵阳市地下空间开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee6c98f937d4
原文节选
第三十三条（节选）　市自然资源和规划主管部门应当会同住房城乡建设、人民防空、交通、综合行政执法（城市管理）等有关主管部门建立完善全市国土空间综合管理信息平台，
会同办理
-/
def check_6af9e89ced0c_33 : Rule := ⟨.joint, "市自然资源和规划主管部门", "会同住房城乡建设、人民防空、交通、综合行政执法（城市管理）等有关主管部门", "建立完善全市国土空间综合管理信息平台"⟩
theorem rule_6af9e89ced0c_33 (e : Evidence) :
    review check_6af9e89ced0c_33 e = .complete ↔ fulfilled check_6af9e89ced0c_33 e :=
  complete_iff check_6af9e89ced0c_33 e
example : tests check_6af9e89ced0c_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文节选
第七条（节选）　常务委员会法制工作机构（以下简称法制工作机构）应当向社会公开征求立法项目、立法建议，
社会公开
-/
def check_01f462d4213f_7 : Rule := ⟨.publicNotice, "常务委员会法制工作机构（以下简称法制工作机构）", "向社会", "公开征求立法项目、立法建议"⟩
theorem rule_01f462d4213f_7 (e : Evidence) :
    review check_01f462d4213f_7 e = .complete ↔ fulfilled check_01f462d4213f_7 e :=
  complete_iff check_01f462d4213f_7 e
example : tests check_01f462d4213f_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵阳市城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d193027132
原文节选
第二十二条（节选）　城市公共客运企业依据法律、法规，优待现役军人、残疾人、老年人等乘车的，县级以上人民政府应当定期予以补贴。
周期办理
-/
def check_77ce5fab741e_22 : Rule := ⟨.period, "城市公共客运企业依据法律、法规，优待现役军人、残疾人、老年人等乘车的，县级以上人民政府", "定期", "予以补贴"⟩
theorem rule_77ce5fab741e_22 (e : Evidence) :
    review check_77ce5fab741e_22 e = .complete ↔ fulfilled check_77ce5fab741e_22 e :=
  complete_iff check_77ce5fab741e_22 e
example : tests check_77ce5fab741e_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a17c294f2d7dba
原文节选
第三十六条（节选）　城市轨道交通运营单位对乘客遗失的物品，应当及时公告招领。
及时办理
-/
def check_eb030e4753ed_36 : Rule := ⟨.time, "城市轨道交通运营单位对乘客遗失的物品，", "及时", "公告招领"⟩
theorem rule_eb030e4753ed_36 (e : Evidence) :
    review check_eb030e4753ed_36 e = .complete ↔ fulfilled check_eb030e4753ed_36 e :=
  complete_iff check_eb030e4753ed_36 e
example : tests check_eb030e4753ed_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a17c294f2d7dba
原文节选
第四十六条（节选）　城市轨道交通建设、运营发生自然灾害、安全事故或者其他突发事件时，城市轨道交通运营单位应当及时启动应急救援预案，
及时办理
-/
def check_eb030e4753ed_46 : Rule := ⟨.time, "城市轨道交通建设、运营发生自然灾害、安全事故或者其他突发事件时，城市轨道交通运营单位", "及时", "启动应急救援预案"⟩
theorem rule_eb030e4753ed_46 (e : Evidence) :
    review check_eb030e4753ed_46 e = .complete ↔ fulfilled check_eb030e4753ed_46 e :=
  complete_iff check_eb030e4753ed_46 e
example : tests check_eb030e4753ed_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a17c294f2d7dba
原文节选
第四十七条（节选）　因节假日、大型活动等原因引起客流量上升的，城市轨道交通运营单位应当及时增加运力，
及时办理
-/
def check_eb030e4753ed_47 : Rule := ⟨.time, "因节假日、大型活动等原因引起客流量上升的，城市轨道交通运营单位", "及时", "增加运力"⟩
theorem rule_eb030e4753ed_47 (e : Evidence) :
    review check_eb030e4753ed_47 e = .complete ↔ fulfilled check_eb030e4753ed_47 e :=
  complete_iff check_eb030e4753ed_47 e
example : tests check_eb030e4753ed_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵阳市大数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d46ced7a0a
原文节选
第二十五条（节选）　县级公安机关应当及时落实上级公安机关通过大数据安全监管服务平台发布的各项指令。
及时办理
-/
def check_ff4c707c008f_25 : Rule := ⟨.time, "县级公安机关", "及时", "落实上级公安机关通过大数据安全监管服务平台发布的各项指令"⟩
theorem rule_ff4c707c008f_25 (e : Evidence) :
    review check_ff4c707c008f_25 e = .complete ↔ fulfilled check_ff4c707c008f_25 e :=
  complete_iff check_ff4c707c008f_25 e
example : tests check_ff4c707c008f_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵阳市市政设施管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d109d07103
原文节选
第二十七条（节选）　道路、桥涵发生损坏影响通行安全时，市政设施管理部门和公安交通管理部门，应当立即采取有效的交通安全措施。
立即办理
-/
def check_4af20b95db40_27 : Rule := ⟨.time, "道路、桥涵发生损坏影响通行安全时，市政设施管理部门和公安交通管理部门，", "立即", "采取有效的交通安全措施"⟩
theorem rule_4af20b95db40_27 (e : Evidence) :
    review check_4af20b95db40_27 e = .complete ↔ fulfilled check_4af20b95db40_27 e :=
  complete_iff check_4af20b95db40_27 e
example : tests check_4af20b95db40_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵阳市市政设施管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d109d07103
原文节选
第三十五条（节选）　因自然生长不符合安全距离标准、影响照明效果或者妨碍道路照明设施维修的树木，园林绿化管理部门应当及时组织修剪。
及时办理
-/
def check_4af20b95db40_35 : Rule := ⟨.time, "因自然生长不符合安全距离标准、影响照明效果或者妨碍道路照明设施维修的树木，园林绿化管理部门", "及时", "组织修剪"⟩
theorem rule_4af20b95db40_35 (e : Evidence) :
    review check_4af20b95db40_35 e = .complete ↔ fulfilled check_4af20b95db40_35 e :=
  complete_iff check_4af20b95db40_35 e
example : tests check_4af20b95db40_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵阳市建设工程安全生产管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d24397713e
原文节选
第十七条（节选）　对施工现场存在的重大安全生产隐患，施工单位应当及时向建设工程安全生产监督管理机构报告。
及时办理
-/
def check_922c6e07c633_17 : Rule := ⟨.time, "对施工现场存在的重大安全生产隐患，施工单位", "及时", "向建设工程安全生产监督管理机构报告"⟩
theorem rule_922c6e07c633_17 (e : Evidence) :
    review check_922c6e07c633_17 e = .complete ↔ fulfilled check_922c6e07c633_17 e :=
  complete_iff check_922c6e07c633_17 e
example : tests check_922c6e07c633_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵阳市建设生态文明城市条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655e389b1d8f
原文节选
第四十条（节选）　有关单位应当及时调查处理新闻媒体报道或者反映的问题，
及时办理
-/
def check_870b444ca203_40 : Rule := ⟨.time, "有关单位", "及时", "调查处理新闻媒体报道或者反映的问题"⟩
theorem rule_870b444ca203_40 (e : Evidence) :
    review check_870b444ca203_40 e = .complete ↔ fulfilled check_870b444ca203_40 e :=
  complete_iff check_870b444ca203_40 e
example : tests check_870b444ca203_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵阳市捐献遗体和角膜办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d130b27642
原文节选
第二条（节选）　捐献的遗体和角膜必须无偿用于医学科学事业。
无偿办理
-/
def check_9ac3a00d9317_2 : Rule := ⟨.free, "捐献的遗体和角膜", "无偿", "用于医学科学事业"⟩
theorem rule_9ac3a00d9317_2 (e : Evidence) :
    review check_9ac3a00d9317_2 e = .complete ↔ fulfilled check_9ac3a00d9317_2 e :=
  complete_iff check_9ac3a00d9317_2 e
example : tests check_9ac3a00d9317_2 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵阳市捐献遗体和角膜办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d130b27642
原文节选
第六条（节选）　红十字会应当向社会公布登记、接受单位的名称、地址、电话及登记、接受的具体事项。
社会公开
-/
def check_9ac3a00d9317_6 : Rule := ⟨.publicNotice, "红十字会", "向社会", "公布登记、接受单位的名称、地址、电话及登记、接受的具体事项"⟩
theorem rule_9ac3a00d9317_6 (e : Evidence) :
    review check_9ac3a00d9317_6 e = .complete ↔ fulfilled check_9ac3a00d9317_6 e :=
  complete_iff check_9ac3a00d9317_6 e
example : tests check_9ac3a00d9317_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵阳市推进文明城市建设规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978238d1410406
原文节选
第二十条（节选）　县级以上人民政府对文明城市建设推进工作中表现突出的单位和个人，应当按照有关规定进行表彰和奖励。
依指定依据办理
-/
def check_25bb6aea62f4_20 : Rule := ⟨.basis, "县级以上人民政府对文明城市建设推进工作中表现突出的单位和个人，", "按照有关规定", "进行表彰和奖励"⟩
theorem rule_25bb6aea62f4_20 (e : Evidence) :
    review check_25bb6aea62f4_20 e = .complete ↔ fulfilled check_25bb6aea62f4_20 e :=
  complete_iff check_25bb6aea62f4_20 e
example : tests check_25bb6aea62f4_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a17eb5b0c
原文节选
第六条（节选）　发展和改革行政主管部门审查项目建议书，应当书面征求财政、规划、国土资源、环境保护等行政管理部门的意见。
书面方式
-/
def check_de214a59729b_6 : Rule := ⟨.written, "发展和改革行政主管部门审查项目建议书，", "书面", "征求财政、规划、国土资源、环境保护等行政管理部门的意见"⟩
theorem rule_de214a59729b_6 (e : Evidence) :
    review check_de214a59729b_6 e = .complete ↔ fulfilled check_de214a59729b_6 e :=
  complete_iff check_de214a59729b_6 e
example : tests check_de214a59729b_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵阳市政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d40e7279f2
原文节选
第二十八条（节选）　县级以上人民政府应当定期开展政府数据共享开放工作评估，
周期办理
-/
def check_d1a988b059d1_28 : Rule := ⟨.period, "县级以上人民政府", "定期", "开展政府数据共享开放工作评估"⟩
theorem rule_d1a988b059d1_28 (e : Evidence) :
    review check_d1a988b059d1_28 e = .complete ↔ fulfilled check_d1a988b059d1_28 e :=
  complete_iff check_d1a988b059d1_28 e
example : tests check_d1a988b059d1_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵阳市档案管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d13fdd797c
原文节选
第十一条（节选）　县级以上人民政府确定的重点建设工程、重大科研和技改以及城市改造、市政建设项目，建设单位和承担部门应当及时收集、整理项目实施各个环节、各种载体的文件资料，
及时办理
-/
def check_aeb66d2ed47f_11 : Rule := ⟨.time, "县级以上人民政府确定的重点建设工程、重大科研和技改以及城市改造、市政建设项目，建设单位和承担部门", "及时", "收集、整理项目实施各个环节、各种载体的文件资料"⟩
theorem rule_aeb66d2ed47f_11 (e : Evidence) :
    review check_aeb66d2ed47f_11 e = .complete ↔ fulfilled check_aeb66d2ed47f_11 e :=
  complete_iff check_aeb66d2ed47f_11 e
example : tests check_aeb66d2ed47f_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵阳市档案管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d13fdd797c
原文节选
第十六条（节选）　裁决结果应当书面通知当事人。
书面方式
-/
def check_aeb66d2ed47f_16 : Rule := ⟨.written, "裁决结果", "书面", "通知当事人"⟩
theorem rule_aeb66d2ed47f_16 (e : Evidence) :
    review check_aeb66d2ed47f_16 e = .complete ↔ fulfilled check_aeb66d2ed47f_16 e :=
  complete_iff check_aeb66d2ed47f_16 e
example : tests check_aeb66d2ed47f_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵阳市残疾人保障规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d390777690
原文节选
第八条（节选）　对有培训和就业需求的残疾人，相关部门应当免费给予职业技能培训。
免费办理
-/
def check_064d3b7bbd89_8 : Rule := ⟨.free, "对有培训和就业需求的残疾人，相关部门", "免费", "给予职业技能培训"⟩
theorem rule_064d3b7bbd89_8 (e : Evidence) :
    review check_064d3b7bbd89_8 e = .complete ↔ fulfilled check_064d3b7bbd89_8 e :=
  complete_iff check_064d3b7bbd89_8 e
example : tests check_064d3b7bbd89_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵阳市残疾人保障规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d390777690
原文节选
第十二条（节选）　残疾人联合会和县级以上人民政府民政、体育等有关主管部门，应当每年向社会公布残疾人就业保障金的征缴、使用情况和彩票公益金的划出、拨付、使用情况，
逐年办理
-/
def check_064d3b7bbd89_12 : Rule := ⟨.period, "残疾人联合会和县级以上人民政府民政、体育等有关主管部门，", "每年", "向社会公布残疾人就业保障金的征缴、使用情况和彩票公益金的划出、拨付、使用情况"⟩
theorem rule_064d3b7bbd89_12 (e : Evidence) :
    review check_064d3b7bbd89_12 e = .complete ↔ fulfilled check_064d3b7bbd89_12 e :=
  complete_iff check_064d3b7bbd89_12 e
example : tests check_064d3b7bbd89_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d35b3a716f
原文节选
第十五条（节选）　住房城乡建设主管部门应当定期对新建民用建筑工程和既有民用建筑节能改造、能效测评等执行民用建筑节能强制性标准的情况进行监督检查，
周期办理
-/
def check_83ead596ad44_15 : Rule := ⟨.period, "住房城乡建设主管部门", "定期", "对新建民用建筑工程和既有民用建筑节能改造、能效测评等执行民用建筑节能强制性标准的情况进行监督检查"⟩
theorem rule_83ead596ad44_15 (e : Evidence) :
    review check_83ead596ad44_15 e = .complete ↔ fulfilled check_83ead596ad44_15 e :=
  complete_iff check_83ead596ad44_15 e
example : tests check_83ead596ad44_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d35b3a716f
原文节选
第三十六条（节选）　使用空调采暖制冷的国家机关办公建筑、居住建筑和其他公共建筑的室内温度，应当按照有关规定进行合理调控。
依指定依据办理
-/
def check_83ead596ad44_36 : Rule := ⟨.basis, "使用空调采暖制冷的国家机关办公建筑、居住建筑和其他公共建筑的室内温度，", "按照有关规定", "进行合理调控"⟩
theorem rule_83ead596ad44_36 (e : Evidence) :
    review check_83ead596ad44_36 e = .complete ↔ fulfilled check_83ead596ad44_36 e :=
  complete_iff check_83ead596ad44_36 e
example : tests check_83ead596ad44_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵阳市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018488c0f8457283
原文节选
第三十三条（节选）　接到火警后，消防救援队、专职消防队应当立即赶赴火灾现场，
立即办理
-/
def check_cf892b4be120_33 : Rule := ⟨.time, "接到火警后，消防救援队、专职消防队", "立即", "赶赴火灾现场"⟩
theorem rule_cf892b4be120_33 (e : Evidence) :
    review check_cf892b4be120_33 e = .complete ↔ fulfilled check_cf892b4be120_33 e :=
  complete_iff check_cf892b4be120_33 e
example : tests check_cf892b4be120_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵阳市湿地公园保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bf4c8f0de3
原文节选
第二十二条（节选）　建设活动结束后，应当及时清理场地，
及时办理
-/
def check_c73f9a51d1e1_22 : Rule := ⟨.time, "建设活动结束后，", "及时", "清理场地"⟩
theorem rule_c73f9a51d1e1_22 (e : Evidence) :
    review check_c73f9a51d1e1_22 e = .complete ↔ fulfilled check_c73f9a51d1e1_22 e :=
  complete_iff check_c73f9a51d1e1_22 e
example : tests check_c73f9a51d1e1_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵阳市烟花爆竹安全管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d1f6a379a1
原文节选
第九条（节选）　举办焰火晚会以及其他大型焰火燃放活动，应当按照分级管理的规定报经公安机关许可。
依指定依据办理
-/
def check_a840bd639631_9 : Rule := ⟨.basis, "举办焰火晚会以及其他大型焰火燃放活动，", "按照分级管理的规定", "报经公安机关许可"⟩
theorem rule_a840bd639631_9 (e : Evidence) :
    review check_a840bd639631_9 e = .complete ↔ fulfilled check_a840bd639631_9 e :=
  complete_iff check_a840bd639631_9 e
example : tests check_a840bd639631_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵阳市环城林带建设保护办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655c2e181d7f
原文节选
第十五条（节选）　发生森林火警、火灾，林权所有者、使用者或者其他人员应当及时向当地人民政府报告，
及时办理
-/
def check_3fda07564dcd_15 : Rule := ⟨.time, "发生森林火警、火灾，林权所有者、使用者或者其他人员", "及时", "向当地人民政府报告"⟩
theorem rule_3fda07564dcd_15 (e : Evidence) :
    review check_3fda07564dcd_15 e = .complete ↔ fulfilled check_3fda07564dcd_15 e :=
  complete_iff check_3fda07564dcd_15 e
example : tests check_3fda07564dcd_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵阳市社区工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e508f5f9f
原文节选
第二十四条（节选）　人大代表应当定期到社区接待、走访居民群众，
周期办理
-/
def check_9eca3a134421_24 : Rule := ⟨.period, "人大代表", "定期", "到社区接待、走访居民群众"⟩
theorem rule_9eca3a134421_24 (e : Evidence) :
    review check_9eca3a134421_24 e = .complete ↔ fulfilled check_9eca3a134421_24 e :=
  complete_iff check_9eca3a134421_24 e
example : tests check_9eca3a134421_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵阳市社区工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e508f5f9f
原文节选
第三十一条（节选）　社区服务管理机构以及网格工作人员对采集的基础信息，应当按照保密的有关规定使用和管理。
依指定依据办理
-/
def check_9eca3a134421_31 : Rule := ⟨.basis, "社区服务管理机构以及网格工作人员对采集的基础信息，", "按照保密的有关规定", "使用和管理"⟩
theorem rule_9eca3a134421_31 (e : Evidence) :
    review check_9eca3a134421_31 e = .complete ↔ fulfilled check_9eca3a134421_31 e :=
  complete_iff check_9eca3a134421_31 e
example : tests check_9eca3a134421_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵阳市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3f429769e
原文节选
第二十一条（节选）　公安、司法行政、民政、人力资源社会保障、卫生健康等主管部门和乡（镇）人民政府、街道办事处，应当及时通过戒毒康复工作大数据应用平台采录、处理相关信息，
及时办理
-/
def check_454554ce01c4_21 : Rule := ⟨.time, "公安、司法行政、民政、人力资源社会保障、卫生健康等主管部门和乡（镇）人民政府、街道办事处，", "及时", "通过戒毒康复工作大数据应用平台采录、处理相关信息"⟩
theorem rule_454554ce01c4_21 (e : Evidence) :
    review check_454554ce01c4_21 e = .complete ↔ fulfilled check_454554ce01c4_21 e :=
  complete_iff check_454554ce01c4_21 e
example : tests check_454554ce01c4_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵阳市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3f429769e
原文节选
第三十二条（节选）　社区戒毒康复人员下落不明的，社区戒毒康复工作小组应当及时报告乡（镇）人民政府、街道办事处、公安派出所，
及时办理
-/
def check_454554ce01c4_32 : Rule := ⟨.time, "社区戒毒康复人员下落不明的，社区戒毒康复工作小组", "及时", "报告乡（镇）人民政府、街道办事处、公安派出所"⟩
theorem rule_454554ce01c4_32 (e : Evidence) :
    review check_454554ce01c4_32 e = .complete ↔ fulfilled check_454554ce01c4_32 e :=
  complete_iff check_454554ce01c4_32 e
example : tests check_454554ce01c4_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵阳市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6c3981f0ce1
原文节选
第四条（节选）　街道办事处应当及时回应、主动解决居民合理诉求，
及时办理
-/
def check_84d00649208b_4 : Rule := ⟨.time, "街道办事处", "及时", "回应、主动解决居民合理诉求"⟩
theorem rule_84d00649208b_4 (e : Evidence) :
    review check_84d00649208b_4 e = .complete ↔ fulfilled check_84d00649208b_4 e :=
  complete_iff check_84d00649208b_4 e
example : tests check_84d00649208b_4 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee64fd7a7f4f
原文节选
第十八条（节选）　公共汽车驾驶人遇有乘车人妨碍行车安全的行为时，应当及时将车停至安全位置，
及时办理
-/
def check_ff29260a9f8b_18 : Rule := ⟨.time, "公共汽车驾驶人遇有乘车人妨碍行车安全的行为时，", "及时", "将车停至安全位置"⟩
theorem rule_ff29260a9f8b_18 (e : Evidence) :
    review check_ff29260a9f8b_18 e = .complete ↔ fulfilled check_ff29260a9f8b_18 e :=
  complete_iff check_ff29260a9f8b_18 e
example : tests check_ff29260a9f8b_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee64fd7a7f4f
原文节选
第三十条（节选）　公安交通主管部门应当定期对交通组织及交通信号灯、交通标志、交通标线、交通隔离设施的设置进行评估，
周期办理
-/
def check_ff29260a9f8b_30 : Rule := ⟨.period, "公安交通主管部门", "定期", "对交通组织及交通信号灯、交通标志、交通标线、交通隔离设施的设置进行评估"⟩
theorem rule_ff29260a9f8b_30 (e : Evidence) :
    review check_ff29260a9f8b_30 e = .complete ↔ fulfilled check_ff29260a9f8b_30 e :=
  complete_iff check_ff29260a9f8b_30 e
example : tests check_ff29260a9f8b_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵阳综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3c7a7769b
原文节选
第二十八条（节选）　管委会或者其他有关主管部门应当及时向投诉、举报人反馈处理结果。
及时办理
-/
def check_61a23c41406f_28 : Rule := ⟨.time, "管委会或者其他有关主管部门", "及时", "向投诉、举报人反馈处理结果"⟩
theorem rule_61a23c41406f_28 (e : Evidence) :
    review check_61a23c41406f_28 e = .complete ↔ fulfilled check_61a23c41406f_28 e :=
  complete_iff check_61a23c41406f_28 e
example : tests check_61a23c41406f_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
