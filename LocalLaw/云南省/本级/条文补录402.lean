import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《云南省民办教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbfedf1ac8
原文节选
第七条（节选）　申请筹设民办学校的，应当提交《中华人民共和国民办教育促进法》规定的材料。
条件义务
-/
def check_3235798723b2_7 : Clause := .duty "申请筹设民办学校的" "" "提交《中华人民共和国民办教育促进法》规定的材料"
theorem rule_3235798723b2_7 (f : Key → Fact) :
    evaluate check_3235798723b2_7 f = .opposed ↔ Opposed check_3235798723b2_7 f :=
  opposed_iff _ _
example : probes check_3235798723b2_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省民族乡工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5610c246c
原文节选
第二十条（节选）　县以上农业、林业、扶贫等行政部门应当有计划地帮助民族乡发展沼气等替代能源，并对替代能源设施建设给予补助。
并列义务
-/
def check_31b103bfedbe_20 : Clause := .both "县以上农业、林业、扶贫等行政部门" "有计划地帮助民族乡发展沼气等替代能源" "对替代能源设施建设给予补助"
theorem rule_31b103bfedbe_20 (f : Key → Fact) :
    evaluate check_31b103bfedbe_20 f = .opposed ↔ Opposed check_31b103bfedbe_20 f :=
  opposed_iff _ _
example : probes check_31b103bfedbe_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630adc12d33eec
原文节选
第十六条（节选）　农村土地承包经营权依法流转的，应当同时明确该土地上水利工程的运行维护主体。
条件义务
-/
def check_9b95c1a0a03f_16 : Clause := .duty "农村土地承包经营权依法流转的" "" "同时明确该土地上水利工程的运行维护主体"
theorem rule_9b95c1a0a03f_16 (f : Key → Fact) :
    evaluate check_9b95c1a0a03f_16 f = .opposed ↔ Opposed check_9b95c1a0a03f_16 f :=
  opposed_iff _ _
example : probes check_9b95c1a0a03f_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630adc12d33eec
原文节选
第十九条（节选）　确需占用水利工程或者造成水利工程功能丧失的，应当按照有关规定新建替代水利工程或者给予补偿。
条件义务
-/
def check_9b95c1a0a03f_19 : Clause := .duty "确需占用水利工程或者造成水利工程功能丧失的" "" "按照有关规定新建替代水利工程或者给予补偿"
theorem rule_9b95c1a0a03f_19 (f : Key → Fact) :
    evaluate check_9b95c1a0a03f_19 f = .opposed ↔ Opposed check_9b95c1a0a03f_19 f :=
  opposed_iff _ _
example : probes check_9b95c1a0a03f_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192942e46173782
原文节选
第二十七条（节选）　生产建设单位在建设和生产活动中造成水土流失的，应当采取措施及时治理。
条件义务
-/
def check_abd02babb14d_27 : Clause := .duty "生产建设单位在建设和生产活动中造成水土流失的" "" "采取措施及时治理"
theorem rule_abd02babb14d_27 (f : Key → Fact) :
    evaluate check_abd02babb14d_27 f = .opposed ↔ Opposed check_abd02babb14d_27 f :=
  opposed_iff _ _
example : probes check_abd02babb14d_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省水文条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019292f403f12c67
原文节选
第十一条（节选）　确需增加或者减少水文监测项目的，应当报原批准机关批准。
条件义务
-/
def check_233b9ca539c8_11 : Clause := .duty "确需增加或者减少水文监测项目的" "" "报原批准机关批准"
theorem rule_233b9ca539c8_11 (f : Key → Fact) :
    evaluate check_233b9ca539c8_11 f = .opposed ↔ Opposed check_233b9ca539c8_11 f :=
  opposed_iff _ _
example : probes check_233b9ca539c8_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省水文条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019292f403f12c67
原文节选
第十七条（节选）　水文基础设施建设用地属于公益性事业建设用地范围的，县级以上人民政府应当按照有关规定办理划拨用地手续。
条件义务
-/
def check_233b9ca539c8_17 : Clause := .duty "水文基础设施建设用地属于公益性事业建设用地范围的" "县级以上人民政府" "按照有关规定办理划拨用地手续"
theorem rule_233b9ca539c8_17 (f : Key → Fact) :
    evaluate check_233b9ca539c8_17 f = .opposed ↔ Opposed check_233b9ca539c8_17 f :=
  opposed_iff _ _
example : probes check_233b9ca539c8_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省水文条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019292f403f12c67
原文节选
第二十条（节选）　省水文机构应当对迁移测站的地点、位置、监测环境、测站功能、资料影响等情况进行论证，并根据论证结果确定迁移位置。
并列义务
-/
def check_233b9ca539c8_20 : Clause := .both "省水文机构" "对迁移测站的地点、位置、监测环境、测站功能、资料影响等情况进行论证" "根据论证结果确定迁移位置"
theorem rule_233b9ca539c8_20 (f : Key → Fact) :
    evaluate check_233b9ca539c8_20 f = .opposed ↔ Opposed check_233b9ca539c8_20 f :=
  opposed_iff _ _
example : probes check_233b9ca539c8_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019addde29743146
原文节选
第十一条（节选）　强制医疗案件的被申请人或者被告人没有委托诉讼代理人的，人民法院应当通知法律援助机构指派律师为其提供法律援助。
条件义务
-/
def check_88ed7bdd31cf_11 : Clause := .duty "强制医疗案件的被申请人或者被告人没有委托诉讼代理人的" "人民法院" "通知法律援助机构指派律师为其提供法律援助"
theorem rule_88ed7bdd31cf_11 (f : Key → Fact) :
    evaluate check_88ed7bdd31cf_11 f = .opposed ↔ Opposed check_88ed7bdd31cf_11 f :=
  opposed_iff _ _
example : probes check_88ed7bdd31cf_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162e1c68231d0
原文节选
第八条（节选）　在本省行政区域内建设卫星导航定位基准站的，建设单位应当依法向省人民政府测绘地理信息主管部门备案。
条件义务
-/
def check_b472300564e1_8 : Clause := .duty "在本省行政区域内建设卫星导航定位基准站的" "建设单位" "依法向省人民政府测绘地理信息主管部门备案"
theorem rule_b472300564e1_8 (f : Key → Fact) :
    evaluate check_b472300564e1_8 f = .opposed ↔ Opposed check_b472300564e1_8 f :=
  opposed_iff _ _
example : probes check_b472300564e1_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162e1c68231d0
原文节选
第九条（节选）　卫星导航定位基准站的建设和运行维护单位应当建立数据安全保障制度，并遵守保密法律、行政法规的规定。
并列义务
-/
def check_b472300564e1_9 : Clause := .both "卫星导航定位基准站的建设和运行维护单位" "建立数据安全保障制度" "遵守保密法律、行政法规的规定"
theorem rule_b472300564e1_9 (f : Key → Fact) :
    evaluate check_b472300564e1_9 f = .opposed ↔ Opposed check_b472300564e1_9 f :=
  opposed_iff _ _
example : probes check_b472300564e1_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162e1c68231d0
原文节选
第十四条（节选）　不动产权属证书的附图涉及测绘的，应当由具有相应测绘资质的单位测制。
条件义务
-/
def check_b472300564e1_14 : Clause := .duty "不动产权属证书的附图涉及测绘的" "" "由具有相应测绘资质的单位测制"
theorem rule_b472300564e1_14 (f : Key → Fact) :
    evaluate check_b472300564e1_14 f = .opposed ↔ Opposed check_b472300564e1_14 f :=
  opposed_iff _ _
example : probes check_b472300564e1_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162e1c68231d0
原文节选
第二十七条（节选）　对界线画法、版面等重大内容进行改动的，应当按照地图审核程序重新送审。
条件义务
-/
def check_b472300564e1_27 : Clause := .duty "对界线画法、版面等重大内容进行改动的" "" "按照地图审核程序重新送审"
theorem rule_b472300564e1_27 (f : Key → Fact) :
    evaluate check_b472300564e1_27 f = .opposed ↔ Opposed check_b472300564e1_27 f :=
  opposed_iff _ _
example : probes check_b472300564e1_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162e1c68231d0
原文节选
第二十八条（节选）　在公开出版物或者通过公开展示、登载等方式使用各类地图的，应当使用经依法审核批准的地图。
条件义务
-/
def check_b472300564e1_28 : Clause := .duty "在公开出版物或者通过公开展示、登载等方式使用各类地图的" "" "使用经依法审核批准的地图"
theorem rule_b472300564e1_28 (f : Key → Fact) :
    evaluate check_b472300564e1_28 f = .opposed ↔ Opposed check_b472300564e1_28 f :=
  opposed_iff _ _
example : probes check_b472300564e1_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162e1c68231d0
原文节选
第二十九条（节选）　互联网地图服务单位向公众提供地理位置定位、地理信息上传标注和地图数据库开发等服务的，应当依法取得相应的测绘资质证书。
条件义务
-/
def check_b472300564e1_29 : Clause := .duty "互联网地图服务单位向公众提供地理位置定位、地理信息上传标注和地图数据库开发等服务的" "" "依法取得相应的测绘资质证书"
theorem rule_b472300564e1_29 (f : Key → Fact) :
    evaluate check_b472300564e1_29 f = .opposed ↔ Opposed check_b472300564e1_29 f :=
  opposed_iff _ _
example : probes check_b472300564e1_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162e1c68231d0
原文节选
第三十条（节选）　编制导航电子地图和公开发行的交通图、旅游图的，应当标载重要的国家机关、公立医疗机构、应急避难场所、旅游服务设施、高等院校、图书馆等公共地理信息。
条件义务
-/
def check_b472300564e1_30 : Clause := .duty "编制导航电子地图和公开发行的交通图、旅游图的" "" "标载重要的国家机关、公立医疗机构、应急避难场所、旅游服务设施、高等院校、图书馆等公共地理信息"
theorem rule_b472300564e1_30 (f : Key → Fact) :
    evaluate check_b472300564e1_30 f = .opposed ↔ Opposed check_b472300564e1_30 f :=
  opposed_iff _ _
example : probes check_b472300564e1_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4efff13f5
原文节选
第八条（节选）　提供可选择性商品和服务的，应当事先征得消费者同意。
条件义务
-/
def check_213c6e873c81_8 : Clause := .duty "提供可选择性商品和服务的" "" "事先征得消费者同意"
theorem rule_213c6e873c81_8 (f : Key → Fact) :
    evaluate check_213c6e873c81_8 f = .opposed ↔ Opposed check_213c6e873c81_8 f :=
  opposed_iff _ _
example : probes check_213c6e873c81_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4efff13f5
原文节选
第十一条（节选）　经营者按照规定或者与消费者的约定对商品承担包修、包换、包退（以下简称三包）责任的，应当出具三包凭证并履行承诺。
条件义务
-/
def check_213c6e873c81_11 : Clause := .duty "经营者按照规定或者与消费者的约定对商品承担包修、包换、包退（以下简称三包）责任的" "" "出具三包凭证并履行承诺"
theorem rule_213c6e873c81_11 (f : Key → Fact) :
    evaluate check_213c6e873c81_11 f = .opposed ↔ Opposed check_213c6e873c81_11 f :=
  opposed_iff _ _
example : probes check_213c6e873c81_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4efff13f5
原文节选
第三十八条（节选）　经营者不能证明自己无过错的，应当承担相应责任。
条件义务
-/
def check_213c6e873c81_38 : Clause := .duty "经营者不能证明自己无过错的" "" "承担相应责任"
theorem rule_213c6e873c81_38 (f : Key → Fact) :
    evaluate check_213c6e873c81_38 f = .opposed ↔ Opposed check_213c6e873c81_38 f :=
  opposed_iff _ _
example : probes check_213c6e873c81_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省消防条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b132c70c2db8
原文节选
第十七条（节选）　个人从事《中华人民共和国消防法》第九条、第十条、第十一条、第十二条、第十三条、第十五条、第十六条规定活动的，应当履行对单位规定的消防安全责任和义务。
条件义务
-/
def check_0495550ab552_17 : Clause := .duty "个人从事《中华人民共和国消防法》第九条、第十条、第十一条、第十二条、第十三条、第十五条、第十六条规定活动的" "" "履行对单位规定的消防安全责任和义务"
theorem rule_0495550ab552_17 (f : Key → Fact) :
    evaluate check_0495550ab552_17 f = .opposed ↔ Opposed check_0495550ab552_17 f :=
  opposed_iff _ _
example : probes check_0495550ab552_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284750d10666
原文节选
第十条（节选）　单位和个人使用渔业发展规划确定用于养殖业的国家所有水域、滩涂的，应当依法申请办理养殖证。
条件义务
-/
def check_2d2efe5c1d31_10 : Clause := .duty "单位和个人使用渔业发展规划确定用于养殖业的国家所有水域、滩涂的" "" "依法申请办理养殖证"
theorem rule_2d2efe5c1d31_10 (f : Key → Fact) :
    evaluate check_2d2efe5c1d31_10 f = .opposed ↔ Opposed check_2d2efe5c1d31_10 f :=
  opposed_iff _ _
example : probes check_2d2efe5c1d31_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284750d10666
原文节选
第二十四条（节选）　省外单位和个人进入本省管辖的江河、湖泊从事捕捞作业的，应当向有管辖权的渔业行政主管部门申请办理临时捕捞许可证。
条件义务
-/
def check_2d2efe5c1d31_24 : Clause := .duty "省外单位和个人进入本省管辖的江河、湖泊从事捕捞作业的" "" "向有管辖权的渔业行政主管部门申请办理临时捕捞许可证"
theorem rule_2d2efe5c1d31_24 (f : Key → Fact) :
    evaluate check_2d2efe5c1d31_24 f = .opposed ↔ Opposed check_2d2efe5c1d31_24 f :=
  opposed_iff _ _
example : probes check_2d2efe5c1d31_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第二十条（节选）　对不符合国土空间用途管制要求的，县级以上自然资源主管部门不得办理规划许可。
条件禁止
-/
def check_d6c95ee6fdca_20 : Clause := .ban "对不符合国土空间用途管制要求的" "县级以上自然资源主管部门" "办理规划许可"
theorem rule_d6c95ee6fdca_20 (f : Key → Fact) :
    evaluate check_d6c95ee6fdca_20 f = .opposed ↔ Opposed check_d6c95ee6fdca_20 f :=
  opposed_iff _ _
example : probes check_d6c95ee6fdca_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第三十五条（节选）　昆明市人民政府、有关县级人民政府应当严格控制排污总量，并负责本行政区域内入湖河道水质达标。
并列义务
-/
def check_d6c95ee6fdca_35 : Clause := .both "昆明市人民政府、有关县级人民政府" "严格控制排污总量" "负责本行政区域内入湖河道水质达标"
theorem rule_d6c95ee6fdca_35 (f : Key → Fact) :
    evaluate check_d6c95ee6fdca_35 f = .opposed ↔ Opposed check_d6c95ee6fdca_35 f :=
  opposed_iff _ _
example : probes check_d6c95ee6fdca_35 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省澄江化石地世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282be3a76eec
原文节选
第二十六条（节选）　利用澄江化石到境外进行科学研究、教学、文化交流、科普展示等活动的，应当按照国家有关规定办理相关手续。
条件义务
-/
def check_f3783eef4937_26 : Clause := .duty "利用澄江化石到境外进行科学研究、教学、文化交流、科普展示等活动的" "" "按照国家有关规定办理相关手续"
theorem rule_f3783eef4937_26 (f : Key → Fact) :
    evaluate check_f3783eef4937_26 f = .opposed ↔ Opposed check_f3783eef4937_26 f :=
  opposed_iff _ _
example : probes check_f3783eef4937_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904c98c72458f
原文节选
第五十二条（节选）　燃气经营企业发现燃气用户有违反安全管理情形或者存在安全隐患的，应当告知燃气用户立即停止危及燃气安全的行为并及时整改。
条件义务
-/
def check_945afbc0a546_52 : Clause := .duty "燃气经营企业发现燃气用户有违反安全管理情形或者存在安全隐患的" "" "告知燃气用户立即停止危及燃气安全的行为并及时整改"
theorem rule_945afbc0a546_52 (f : Key → Fact) :
    evaluate check_945afbc0a546_52 f = .opposed ↔ Opposed check_945afbc0a546_52 f :=
  opposed_iff _ _
example : probes check_945afbc0a546_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省玉溪城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8ecf3283d
原文节选
第十一条（节选）　在建筑工程中具备安装使用太阳能等可再生能源设施设备的，工程设计、建设、施工等单位应当将其与主体建筑工程同步设计、同步施工、同步竣工验收、同步交付使用。
条件义务
-/
def check_b9e686adc1df_11 : Clause := .duty "在建筑工程中具备安装使用太阳能等可再生能源设施设备的" "工程设计、建设、施工等单位" "将其与主体建筑工程同步设计、同步施工、同步竣工验收、同步交付使用"
theorem rule_b9e686adc1df_11 (f : Key → Fact) :
    evaluate check_b9e686adc1df_11 f = .opposed ↔ Opposed check_b9e686adc1df_11 f :=
  opposed_iff _ _
example : probes check_b9e686adc1df_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省玉溪城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8ecf3283d
原文节选
第十四条（节选）　门窗需要设置安全设施的，应当采取内置方式设置。
条件义务
-/
def check_b9e686adc1df_14 : Clause := .duty "门窗需要设置安全设施的" "" "采取内置方式设置"
theorem rule_b9e686adc1df_14 (f : Key → Fact) :
    evaluate check_b9e686adc1df_14 f = .opposed ↔ Opposed check_b9e686adc1df_14 f :=
  opposed_iff _ _
example : probes check_b9e686adc1df_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省玉溪城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8ecf3283d
原文节选
第二十一条（节选）　城市建成区内养犬的，应当符合市人民政府的有关规定。
条件义务
-/
def check_b9e686adc1df_21 : Clause := .duty "城市建成区内养犬的" "" "符合市人民政府的有关规定"
theorem rule_b9e686adc1df_21 (f : Key → Fact) :
    evaluate check_b9e686adc1df_21 f = .opposed ↔ Opposed check_b9e686adc1df_21 f :=
  opposed_iff _ _
example : probes check_b9e686adc1df_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省玉溪城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8ecf3283d
原文节选
第三十条（节选）　确实不能实施的，应当缴纳异地补绿代建费。
条件义务
-/
def check_b9e686adc1df_30 : Clause := .duty "确实不能实施的" "" "缴纳异地补绿代建费"
theorem rule_b9e686adc1df_30 (f : Key → Fact) :
    evaluate check_b9e686adc1df_30 f = .opposed ↔ Opposed check_b9e686adc1df_30 f :=
  opposed_iff _ _
example : probes check_b9e686adc1df_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省珍贵树种保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847d95506e9
原文节选
第十一条（节选）　出售、收购、加工国家二级和本省珍贵树种及其制品的，应当逐级报省林业行政主管部门批准。
条件义务
-/
def check_6f346e22ed29_11 : Clause := .duty "出售、收购、加工国家二级和本省珍贵树种及其制品的" "" "逐级报省林业行政主管部门批准"
theorem rule_6f346e22ed29_11 (f : Key → Fact) :
    evaluate check_6f346e22ed29_11 f = .opposed ↔ Opposed check_6f346e22ed29_11 f :=
  opposed_iff _ _
example : probes check_6f346e22ed29_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380fabe50f34
原文节选
第四十八条（节选）　建筑物外墙采用反光材料的，应当符合国家相关规范、规程及标准。
条件义务
-/
def check_7c44ac69deaa_48 : Clause := .duty "建筑物外墙采用反光材料的" "" "符合国家相关规范、规程及标准"
theorem rule_7c44ac69deaa_48 (f : Key → Fact) :
    evaluate check_7c44ac69deaa_48 f = .opposed ↔ Opposed check_7c44ac69deaa_48 f :=
  opposed_iff _ _
example : probes check_7c44ac69deaa_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380596012698
原文节选
第二十一条（节选）　县级以上人民政府商务及其他负有市场监督管理职责的部门发现生物资源及其产品市场供求异常变动的，应当及时通报林业、农业等生物资源管理部门。
条件义务
-/
def check_79a220f59bf1_21 : Clause := .duty "县级以上人民政府商务及其他负有市场监督管理职责的部门发现生物资源及其产品市场供求异常变动的" "" "及时通报林业、农业等生物资源管理部门"
theorem rule_79a220f59bf1_21 (f : Key → Fact) :
    evaluate check_79a220f59bf1_21 f = .opposed ↔ Opposed check_79a220f59bf1_21 f :=
  opposed_iff _ _
example : probes check_79a220f59bf1_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380596012698
原文节选
第二十五条（节选）　任何单位和个人发现疑似外来物种的，应当及时向当地环境保护、林业、农业、卫生等行政主管部门或者相关自然保护地管理机构报告。
条件义务
-/
def check_79a220f59bf1_25 : Clause := .duty "任何单位和个人发现疑似外来物种的" "" "及时向当地环境保护、林业、农业、卫生等行政主管部门或者相关自然保护地管理机构报告"
theorem rule_79a220f59bf1_25 (f : Key → Fact) :
    evaluate check_79a220f59bf1_25 f = .opposed ↔ Opposed check_79a220f59bf1_25 f :=
  opposed_iff _ _
example : probes check_79a220f59bf1_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e9551e2ae2719
原文节选
第二十二条（节选）　电信业务经营者应当支持，并及时搬迁。
并列义务
-/
def check_8c89f888c171_22 : Clause := .both "电信业务经营者" "支持" "及时搬迁"
theorem rule_8c89f888c171_22 (f : Key → Fact) :
    evaluate check_8c89f888c171_22 f = .opposed ↔ Opposed check_8c89f888c171_22 f :=
  opposed_iff _ _
example : probes check_8c89f888c171_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e9551e2ae2719
原文节选
第二十四条（节选）　植物危及电信设施安全的，电信业务经营者应当与其所有人或者管理人协商进行修剪。
条件义务
-/
def check_8c89f888c171_24 : Clause := .duty "植物危及电信设施安全的" "电信业务经营者" "与其所有人或者管理人协商进行修剪"
theorem rule_8c89f888c171_24 (f : Key → Fact) :
    evaluate check_8c89f888c171_24 f = .opposed ↔ Opposed check_8c89f888c171_24 f :=
  opposed_iff _ _
example : probes check_8c89f888c171_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d793751382dd7
原文节选
第三十二条（节选）　当事人坚持以诉讼方式解决矛盾纠纷的，应当保障当事人的诉讼权益。
条件义务
-/
def check_107e7062defb_32 : Clause := .duty "当事人坚持以诉讼方式解决矛盾纠纷的" "" "保障当事人的诉讼权益"
theorem rule_107e7062defb_32 (f : Key → Fact) :
    evaluate check_107e7062defb_32 f = .opposed ↔ Opposed check_107e7062defb_32 f :=
  opposed_iff _ _
example : probes check_107e7062defb_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560fcfe513fe4
原文节选
第三十二条（节选）　法律、法规规定对该单位的法定代表人、主要负责人、实际控制人和其他直接责任人作出惩戒的，应当按照法律、法规的规定执行。
条件义务
-/
def check_646339c1cae0_32 : Clause := .duty "法律、法规规定对该单位的法定代表人、主要负责人、实际控制人和其他直接责任人作出惩戒的" "" "按照法律、法规的规定执行"
theorem rule_646339c1cae0_32 (f : Key → Fact) :
    evaluate check_646339c1cae0_32 f = .opposed ↔ Opposed check_646339c1cae0_32 f :=
  opposed_iff _ _
example : probes check_646339c1cae0_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560fcfe513fe4
原文节选
第三十八条（节选）　符合信用修复条件的，受理单位应当按照国家有关规定予以修复并将修复情况告知信用主体。
条件义务
-/
def check_646339c1cae0_38 : Clause := .duty "符合信用修复条件的" "受理单位" "按照国家有关规定予以修复并将修复情况告知信用主体"
theorem rule_646339c1cae0_38 (f : Key → Fact) :
    evaluate check_646339c1cae0_38 f = .opposed ↔ Opposed check_646339c1cae0_38 f :=
  opposed_iff _ _
example : probes check_646339c1cae0_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文节选
第二十三条（节选）　房屋出租人、管理人、物业服务企业发现承租人有涉毒违法犯罪活动的，应当立即报告公安机关。
条件义务
-/
def check_0b7bf317dc4a_23 : Clause := .duty "房屋出租人、管理人、物业服务企业发现承租人有涉毒违法犯罪活动的" "" "立即报告公安机关"
theorem rule_0b7bf317dc4a_23 (f : Key → Fact) :
    evaluate check_0b7bf317dc4a_23 f = .opposed ↔ Opposed check_0b7bf317dc4a_23 f :=
  opposed_iff _ _
example : probes check_0b7bf317dc4a_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省程海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13459d1d47fae
原文节选
第二十八条（节选）　永胜县人民政府应当严格控制排污总量，并负责本行政区域内入湖河道水质达标。
并列义务
-/
def check_aa0082819e1f_28 : Clause := .both "永胜县人民政府" "严格控制排污总量" "负责本行政区域内入湖河道水质达标"
theorem rule_aa0082819e1f_28 (f : Key → Fact) :
    evaluate check_aa0082819e1f_28 f = .opposed ↔ Opposed check_aa0082819e1f_28 f :=
  opposed_iff _ _
example : probes check_aa0082819e1f_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省程海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13459d1d47fae
原文节选
第三十二条（节选）　程海流域住宿、餐饮等经营者应当配套建设污水处理和垃圾收集设施，并保证正常运行。
并列义务
-/
def check_aa0082819e1f_32 : Clause := .both "程海流域住宿、餐饮等经营者" "配套建设污水处理和垃圾收集设施" "保证正常运行"
theorem rule_aa0082819e1f_32 (f : Key → Fact) :
    evaluate check_aa0082819e1f_32 f = .opposed ↔ Opposed check_aa0082819e1f_32 f :=
  opposed_iff _ _
example : probes check_aa0082819e1f_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1bc2d20ae
原文节选
第三十三条（节选）　单位、个人的不动产或者动产被征用或者征用后毁损、灭失的，应当给予合理补偿。
条件义务
-/
def check_52075afc5d6d_33 : Clause := .duty "单位、个人的不动产或者动产被征用或者征用后毁损、灭失的" "" "给予合理补偿"
theorem rule_52075afc5d6d_33 (f : Key → Fact) :
    evaluate check_52075afc5d6d_33 f = .opposed ↔ Opposed check_52075afc5d6d_33 f :=
  opposed_iff _ _
example : probes check_52075afc5d6d_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省纳西族东巴文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162ef1a6c3240
原文节选
第十九条（节选）　涉及知识产权的，应当符合知识产权保护的相关规定。
条件义务
-/
def check_74fbb3b67dc7_19 : Clause := .duty "涉及知识产权的" "" "符合知识产权保护的相关规定"
theorem rule_74fbb3b67dc7_19 (f : Key → Fact) :
    evaluate check_74fbb3b67dc7_19 f = .opposed ↔ Opposed check_74fbb3b67dc7_19 f :=
  opposed_iff _ _
example : probes check_74fbb3b67dc7_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46aafa036ecb
原文节选
第十六条（节选）　各部门公布本部门管辖范围内统计数据的，应当报同级人民政府统计机构备案。
条件义务
-/
def check_db7f0d5d78cf_16 : Clause := .duty "各部门公布本部门管辖范围内统计数据的" "" "报同级人民政府统计机构备案"
theorem rule_db7f0d5d78cf_16 (f : Key → Fact) :
    evaluate check_db7f0d5d78cf_16 f = .opposed ↔ Opposed check_db7f0d5d78cf_16 f :=
  opposed_iff _ _
example : probes check_db7f0d5d78cf_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0b99ad857086
原文节选
第十四条（节选）　子女或者其他亲属出资购买老年人承租或者居住的唯一住房的，应当保障老年人继续居住的权益。
条件义务
-/
def check_7f478852bd49_14 : Clause := .duty "子女或者其他亲属出资购买老年人承租或者居住的唯一住房的" "" "保障老年人继续居住的权益"
theorem rule_7f478852bd49_14 (f : Key → Fact) :
    evaluate check_7f478852bd49_14 f = .opposed ↔ Opposed check_7f478852bd49_14 f :=
  opposed_iff _ _
example : probes check_7f478852bd49_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83423276d
原文节选
第十八条（节选）　签订集体合同的，不得低于集体合同约定的工资标准。
条件禁止
-/
def check_64f566872831_18 : Clause := .ban "签订集体合同的" "" "低于集体合同约定的工资标准"
theorem rule_64f566872831_18 (f : Key → Fact) :
    evaluate check_64f566872831_18 f = .opposed ↔ Opposed check_64f566872831_18 f :=
  opposed_iff _ _
example : probes check_64f566872831_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764523c3ac67cc
原文节选
第十九条（节选）　卫生健康行政主管部门应当建立完善规范、可及的艾滋病免费咨询检测机构（点），并向社会公布。
并列义务
-/
def check_e18947a3f914_19 : Clause := .both "卫生健康行政主管部门" "建立完善规范、可及的艾滋病免费咨询检测机构（点）" "向社会公布"
theorem rule_e18947a3f914_19 (f : Key → Fact) :
    evaluate check_e18947a3f914_19 f = .opposed ↔ Opposed check_e18947a3f914_19 f :=
  opposed_iff _ _
example : probes check_e18947a3f914_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfbacd1e9c
原文节选
第二十五条（节选）　城镇公共园林绿化、生态景观、环境卫生和洗车业、建筑业等有自建再生水设施或者能够就近利用再生水的，应当使用再生水或者先用再生水。
条件义务
-/
def check_61bb90e5f8bb_25 : Clause := .duty "城镇公共园林绿化、生态景观、环境卫生和洗车业、建筑业等有自建再生水设施或者能够就近利用再生水的" "" "使用再生水或者先用再生水"
theorem rule_61bb90e5f8bb_25 (f : Key → Fact) :
    evaluate check_61bb90e5f8bb_25 f = .opposed ↔ Opposed check_61bb90e5f8bb_25 f :=
  opposed_iff _ _
example : probes check_61bb90e5f8bb_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省花卉产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9072b2858
原文节选
第十一条（节选）　确需变更的，应当报原批准机关批准。
条件义务
-/
def check_a9c82b6ba4c4_11 : Clause := .duty "确需变更的" "" "报原批准机关批准"
theorem rule_a9c82b6ba4c4_11 (f : Key → Fact) :
    evaluate check_a9c82b6ba4c4_11 f = .opposed ↔ Opposed check_a9c82b6ba4c4_11 f :=
  opposed_iff _ _
example : probes check_a9c82b6ba4c4_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省花卉产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9072b2858
原文节选
第十七条（节选）　省、有关州市县人民政府应当安排专项资金扶持花卉产业的发展，并随着财政收入的增长逐步加大投入。
并列义务
-/
def check_a9c82b6ba4c4_17 : Clause := .both "省、有关州市县人民政府" "安排专项资金扶持花卉产业的发展" "随着财政收入的增长逐步加大投入"
theorem rule_a9c82b6ba4c4_17 (f : Key → Fact) :
    evaluate check_a9c82b6ba4c4_17 f = .opposed ↔ Opposed check_a9c82b6ba4c4_17 f :=
  opposed_iff _ _
example : probes check_a9c82b6ba4c4_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省花卉产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9072b2858
原文节选
第三十一条（节选）　单位和个人因科研和育种需要利用花卉种质资源的，农业、林业行政主管部门、花卉管理机构应当提供服务和帮助。
条件义务
-/
def check_a9c82b6ba4c4_31 : Clause := .duty "单位和个人因科研和育种需要利用花卉种质资源的" "农业、林业行政主管部门、花卉管理机构" "提供服务和帮助"
theorem rule_a9c82b6ba4c4_31 (f : Key → Fact) :
    evaluate check_a9c82b6ba4c4_31 f = .opposed ↔ Opposed check_a9c82b6ba4c4_31 f :=
  opposed_iff _ _
example : probes check_a9c82b6ba4c4_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a06526cf
原文节选
第十五条（节选）　行业协会设立分支机构或者代表机构的，应当向登记管理机关申请登记。
条件义务
-/
def check_a92ef30ec1ab_15 : Clause := .duty "行业协会设立分支机构或者代表机构的" "" "向登记管理机关申请登记"
theorem rule_a92ef30ec1ab_15 (f : Key → Fact) :
    evaluate check_a92ef30ec1ab_15 f = .opposed ↔ Opposed check_a92ef30ec1ab_15 f :=
  opposed_iff _ _
example : probes check_a92ef30ec1ab_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a06526cf
原文节选
第三十六条（节选）　县级以上人民政府及其行业管理部门和其他有关部门委托行业协会承担公共事务的，应当向受委托的行业协会支付费用。
条件义务
-/
def check_a92ef30ec1ab_36 : Clause := .duty "县级以上人民政府及其行业管理部门和其他有关部门委托行业协会承担公共事务的" "" "向受委托的行业协会支付费用"
theorem rule_a92ef30ec1ab_36 (f : Key → Fact) :
    evaluate check_a92ef30ec1ab_36 f = .opposed ↔ Opposed check_a92ef30ec1ab_36 f :=
  opposed_iff _ _
example : probes check_a92ef30ec1ab_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01d35607d331c
原文节选
第十二条（节选）　对不符合国土空间用途管制要求的，县级以上人民政府自然资源部门不得办理规划许可。
条件禁止
-/
def check_b8ffb56a6d1d_12 : Clause := .ban "对不符合国土空间用途管制要求的" "县级以上人民政府自然资源部门" "办理规划许可"
theorem rule_b8ffb56a6d1d_12 (f : Key → Fact) :
    evaluate check_b8ffb56a6d1d_12 f = .opposed ↔ Opposed check_b8ffb56a6d1d_12 f :=
  opposed_iff _ _
example : probes check_b8ffb56a6d1d_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01d35607d331c
原文节选
第三十四条（节选）　排污单位通过清洁生产和污染治理等措施削减依法核定的重点水污染物排放总量的，县级以上人民政府应当依法采取财政、税收、价格、政府采购等方面的政策和措施予以鼓励和支持。
条件义务
-/
def check_b8ffb56a6d1d_34 : Clause := .duty "排污单位通过清洁生产和污染治理等措施削减依法核定的重点水污染物排放总量的" "县级以上人民政府" "依法采取财政、税收、价格、政府采购等方面的政策和措施予以鼓励和支持"
theorem rule_b8ffb56a6d1d_34 (f : Key → Fact) :
    evaluate check_b8ffb56a6d1d_34 f = .opposed ↔ Opposed check_b8ffb56a6d1d_34 f :=
  opposed_iff _ _
example : probes check_b8ffb56a6d1d_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省边境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddf05f1cb5
原文节选
第十六条（节选）　边境地区居民持有效出境入境证件从规定的口岸和边境通道进入邻国的，应当在限定范围内停留并在规定期限内返回。
条件义务
-/
def check_7c834a18e29e_16 : Clause := .duty "边境地区居民持有效出境入境证件从规定的口岸和边境通道进入邻国的" "" "在限定范围内停留并在规定期限内返回"
theorem rule_7c834a18e29e_16 (f : Key → Fact) :
    evaluate check_7c834a18e29e_16 f = .opposed ↔ Opposed check_7c834a18e29e_16 f :=
  opposed_iff _ _
example : probes check_7c834a18e29e_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省边境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddf05f1cb5
原文节选
第二十六条（节选）　口岸、边境通道各查验机关对边境县级以上人民政府组织的到毗邻国家边境地区开展的对外经贸合作、教育科技文化交流等涉及人员、物资出境入境的，应当提供出境入境便利。
条件义务
-/
def check_7c834a18e29e_26 : Clause := .duty "口岸、边境通道各查验机关对边境县级以上人民政府组织的到毗邻国家边境地区开展的对外经贸合作、教育科技文化交流等涉及人员、物资出境入境的" "" "提供出境入境便利"
theorem rule_7c834a18e29e_26 (f : Key → Fact) :
    evaluate check_7c834a18e29e_26 f = .opposed ↔ Opposed check_7c834a18e29e_26 f :=
  opposed_iff _ _
example : probes check_7c834a18e29e_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省违法建筑处置规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46b4a3836f3a
原文节选
第二十六条（节选）　对当事人合法权益造成损害的，应当依法予以赔偿。
条件义务
-/
def check_4ed51133e6c5_26 : Clause := .duty "对当事人合法权益造成损害的" "" "依法予以赔偿"
theorem rule_4ed51133e6c5_26 (f : Key → Fact) :
    evaluate check_4ed51133e6c5_26 f = .opposed ↔ Opposed check_4ed51133e6c5_26 f :=
  opposed_iff _ _
example : probes check_4ed51133e6c5_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第十二条（节选）　已注册登记的机动车更换发动机或者车身（车架）的，应当向注册登记的公安机关交通管理部门申请变更登记。
条件义务
-/
def check_3448b42a8954_12 : Clause := .duty "已注册登记的机动车更换发动机或者车身（车架）的" "" "向注册登记的公安机关交通管理部门申请变更登记"
theorem rule_3448b42a8954_12 (f : Key → Fact) :
    evaluate check_3448b42a8954_12 f = .opposed ↔ Opposed check_3448b42a8954_12 f :=
  opposed_iff _ _
example : probes check_3448b42a8954_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第十九条（节选）　旅游客运车、三类以上班线客车、危险品运输车和校车的所有人应当给车辆安装和使用符合标准的具有行驶记录功能的卫星定位装置，并接入交通运输、公安机关交通管理等部门的监控平台和所属单位的公共监管与服务平台。
并列义务
-/
def check_3448b42a8954_19 : Clause := .both "旅游客运车、三类以上班线客车、危险品运输车和校车的所有人" "给车辆安装和使用符合标准的具有行驶记录功能的卫星定位装置" "接入交通运输、公安机关交通管理等部门的监控平台和所属单位的公共监管与服务平台"
theorem rule_3448b42a8954_19 (f : Key → Fact) :
    evaluate check_3448b42a8954_19 f = .opposed ↔ Opposed check_3448b42a8954_19 f :=
  opposed_iff _ _
example : probes check_3448b42a8954_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第五十四条（节选）　因抢救受伤人员变动现场的，应当依次标明位置。
条件义务
-/
def check_3448b42a8954_54 : Clause := .duty "因抢救受伤人员变动现场的" "" "依次标明位置"
theorem rule_3448b42a8954_54 (f : Key → Fact) :
    evaluate check_3448b42a8954_54 f = .opposed ↔ Opposed check_3448b42a8954_54 f :=
  opposed_iff _ _
example : probes check_3448b42a8954_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a2164c6df7
原文节选
第十六条（节选）　班车客运的经营主体、起讫地变更的，应当按照重新许可办理。
条件义务
-/
def check_6110da471c08_16 : Clause := .duty "班车客运的经营主体、起讫地变更的" "" "按照重新许可办理"
theorem rule_6110da471c08_16 (f : Key → Fact) :
    evaluate check_6110da471c08_16 f = .opposed ↔ Opposed check_6110da471c08_16 f :=
  opposed_iff _ _
example : probes check_6110da471c08_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省重点高原湖泊入湖河道保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13810ff7f0a55
原文节选
第二十条（节选）　县级以上人民政府有关部门编制或者修改规划涉及入湖河道的，应当征求同级水行政主管部门和湖泊管理机构的意见。
条件义务
-/
def check_4579c6346962_20 : Clause := .duty "县级以上人民政府有关部门编制或者修改规划涉及入湖河道的" "" "征求同级水行政主管部门和湖泊管理机构的意见"
theorem rule_4579c6346962_20 (f : Key → Fact) :
    evaluate check_4579c6346962_20 f = .opposed ↔ Opposed check_4579c6346962_20 f :=
  opposed_iff _ _
example : probes check_4579c6346962_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fb5eaa36f2e53
原文节选
第十六条（节选）　因科学研究、人工培植、文化交流等特殊需要采集省重点保护野生植物的，应当在采集前向县级人民政府野生植物保护主管部门报备有关材料。
条件义务
-/
def check_e51433ff7a1e_16 : Clause := .duty "因科学研究、人工培植、文化交流等特殊需要采集省重点保护野生植物的" "" "在采集前向县级人民政府野生植物保护主管部门报备有关材料"
theorem rule_e51433ff7a1e_16 (f : Key → Fact) :
    evaluate check_e51433ff7a1e_16 f = .opposed ↔ Opposed check_e51433ff7a1e_16 f :=
  opposed_iff _ _
example : probes check_e51433ff7a1e_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fb5eaa36f2e53
原文节选
第十九条（节选）　出售人工培植国家和省重点保护野生植物同种植物的，应当提供县级以上人民政府野生植物保护主管部门或者其授权的机构出具的证明文件等合法来源证明。
条件义务
-/
def check_e51433ff7a1e_19 : Clause := .duty "出售人工培植国家和省重点保护野生植物同种植物的" "" "提供县级以上人民政府野生植物保护主管部门或者其授权的机构出具的证明文件等合法来源证明"
theorem rule_e51433ff7a1e_19 (f : Key → Fact) :
    evaluate check_e51433ff7a1e_19 f = .opposed ↔ Opposed check_e51433ff7a1e_19 f :=
  opposed_iff _ _
example : probes check_e51433ff7a1e_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12de6e2504bce
原文节选
第二十三条（节选）　铁路运输企业发现邻近铁路线路和铁路电力设施的杆塔、烟囱、广告牌（匾）等设施危及铁路安全的，应当及时告知所有人、管理人或者使用人采取措施消除安全隐患。
条件义务
-/
def check_89d26a5e34bd_23 : Clause := .duty "铁路运输企业发现邻近铁路线路和铁路电力设施的杆塔、烟囱、广告牌（匾）等设施危及铁路安全的" "" "及时告知所有人、管理人或者使用人采取措施消除安全隐患"
theorem rule_89d26a5e34bd_23 (f : Key → Fact) :
    evaluate check_89d26a5e34bd_23 f = .opposed ↔ Opposed check_89d26a5e34bd_23 f :=
  opposed_iff _ _
example : probes check_89d26a5e34bd_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12de6e2504bce
原文节选
第二十五条（节选）　铁路运输企业发现铁路线路两侧的山坡地存在水土流失风险可能影响铁路安全的，应当及时向当地人民政府报告。
条件义务
-/
def check_89d26a5e34bd_25 : Clause := .duty "铁路运输企业发现铁路线路两侧的山坡地存在水土流失风险可能影响铁路安全的" "" "及时向当地人民政府报告"
theorem rule_89d26a5e34bd_25 (f : Key → Fact) :
    evaluate check_89d26a5e34bd_25 f = .opposed ↔ Opposed check_89d26a5e34bd_25 f :=
  opposed_iff _ _
example : probes check_89d26a5e34bd_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文节选
第二十条（节选）　生态保护核心区内的原住居民确有必要迁出的，应当有计划迁出并妥善安置。
条件义务
-/
def check_a6c1c93fcfac_20 : Clause := .duty "生态保护核心区内的原住居民确有必要迁出的" "" "有计划迁出并妥善安置"
theorem rule_a6c1c93fcfac_20 (f : Key → Fact) :
    evaluate check_a6c1c93fcfac_20 f = .opposed ↔ Opposed check_a6c1c93fcfac_20 f :=
  opposed_iff _ _
example : probes check_a6c1c93fcfac_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e9582061e2d62
原文节选
第十九条（节选）　人工繁育国家重点保护陆生野生动物的，应当按照国家有关规定取得人工繁育许可证。
条件义务
-/
def check_70c04c95a4c5_19 : Clause := .duty "人工繁育国家重点保护陆生野生动物的" "" "按照国家有关规定取得人工繁育许可证"
theorem rule_70c04c95a4c5_19 (f : Key → Fact) :
    evaluate check_70c04c95a4c5_19 f = .opposed ↔ Opposed check_70c04c95a4c5_19 f :=
  opposed_iff _ _
example : probes check_70c04c95a4c5_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9bce318a3
原文节选
第七条（节选）　职工一方首席代表因故变更的，应当从参加协商的代表中重新推选。
条件义务
-/
def check_400fe869816a_7 : Clause := .duty "职工一方首席代表因故变更的" "" "从参加协商的代表中重新推选"
theorem rule_400fe869816a_7 (f : Key → Fact) :
    evaluate check_400fe869816a_7 f = .opposed ↔ Opposed check_400fe869816a_7 f :=
  opposed_iff _ _
example : probes check_400fe869816a_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9bce318a3
原文节选
第八条（节选）　协商代表因故缺额的，应当及时补选。
条件义务
-/
def check_400fe869816a_8 : Clause := .duty "协商代表因故缺额的" "" "及时补选"
theorem rule_400fe869816a_8 (f : Key → Fact) :
    evaluate check_400fe869816a_8 f = .opposed ↔ Opposed check_400fe869816a_8 f :=
  opposed_iff _ _
example : probes check_400fe869816a_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9bce318a3
原文节选
第二十八条（节选）　企业或者职工一方不履行集体合同或者履行集体合同不符合约定的，应当依法承担违约责任。
条件义务
-/
def check_400fe869816a_28 : Clause := .duty "企业或者职工一方不履行集体合同或者履行集体合同不符合约定的" "" "依法承担违约责任"
theorem rule_400fe869816a_28 (f : Key → Fact) :
    evaluate check_400fe869816a_28 f = .opposed ↔ Opposed check_400fe869816a_28 f :=
  opposed_iff _ _
example : probes check_400fe869816a_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df95441e74
原文节选
第四十二条（节选）　代表性传承人无正当理由不履行规定职责的，县级以上人民政府文化行政主管部门应当取消其代表性传承人资格。
条件义务
-/
def check_f5ea3bef7e3b_42 : Clause := .duty "代表性传承人无正当理由不履行规定职责的" "县级以上人民政府文化行政主管部门" "取消其代表性传承人资格"
theorem rule_f5ea3bef7e3b_42 (f : Key → Fact) :
    evaluate check_f5ea3bef7e3b_42 f = .opposed ↔ Opposed check_f5ea3bef7e3b_42 f :=
  opposed_iff _ _
example : probes check_f5ea3bef7e3b_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea18872988
原文节选
第十四条（节选）　依法当场征收或者经财政部门批准需要当场征收的，执收单位、受委托单位应当按照规定将所收款项全额缴入财政部门规定的银行账户。
条件义务
-/
def check_177328e32259_14 : Clause := .duty "依法当场征收或者经财政部门批准需要当场征收的" "执收单位、受委托单位" "按照规定将所收款项全额缴入财政部门规定的银行账户"
theorem rule_177328e32259_14 (f : Key → Fact) :
    evaluate check_177328e32259_14 f = .opposed ↔ Opposed check_177328e32259_14 f :=
  opposed_iff _ _
example : probes check_177328e32259_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea18872988
原文节选
第二十一条（节选）　有法定专项用途的，应当专款专用。
条件义务
-/
def check_177328e32259_21 : Clause := .duty "有法定专项用途的" "" "专款专用"
theorem rule_177328e32259_21 (f : Key → Fact) :
    evaluate check_177328e32259_21 f = .opposed ↔ Opposed check_177328e32259_21 f :=
  opposed_iff _ _
example : probes check_177328e32259_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea18872988
原文节选
第四十条（节选）　税务机关根据法律、法规、规章的规定和国务院及其有关部门、省人民政府的决定征收非税收入的，应当按照国家和省人民政府的有关规定执行。
条件义务
-/
def check_177328e32259_40 : Clause := .duty "税务机关根据法律、法规、规章的规定和国务院及其有关部门、省人民政府的决定征收非税收入的" "" "按照国家和省人民政府的有关规定执行"
theorem rule_177328e32259_40 (f : Key → Fact) :
    evaluate check_177328e32259_40 f = .opposed ↔ Opposed check_177328e32259_40 f :=
  opposed_iff _ _
example : probes check_177328e32259_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262b8c0f1330c
原文节选
第十七条（节选）　乡（镇）预算草案经批准由县（市、区）人民政府代编的，应当听取乡（镇）人大代表、人大主席团和乡（镇）人民政府的意见。
条件义务
-/
def check_e7cdf2e70fbc_17 : Clause := .duty "乡（镇）预算草案经批准由县（市、区）人民政府代编的" "" "听取乡（镇）人大代表、人大主席团和乡（镇）人民政府的意见"
theorem rule_e7cdf2e70fbc_17 (f : Key → Fact) :
    evaluate check_e7cdf2e70fbc_17 f = .opposed ↔ Opposed check_e7cdf2e70fbc_17 f :=
  opposed_iff _ _
example : probes check_e7cdf2e70fbc_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262bd9dc5332d
原文节选
第三十条（节选）　未成年人的父母或者其他监护人、学校、村（居）民委员会发现有人教唆、胁迫、引诱未成年人实施严重不良行为的，应当立即向公安机关报告。
条件义务
-/
def check_ad2cf94bfbcd_30 : Clause := .duty "未成年人的父母或者其他监护人、学校、村（居）民委员会发现有人教唆、胁迫、引诱未成年人实施严重不良行为的" "" "立即向公安机关报告"
theorem rule_ad2cf94bfbcd_30 (f : Key → Fact) :
    evaluate check_ad2cf94bfbcd_30 f = .opposed ↔ Opposed check_ad2cf94bfbcd_30 f :=
  opposed_iff _ _
example : probes check_ad2cf94bfbcd_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a777d26e6a
原文节选
第十四条（节选）　已编制的镇总体规划、乡规划、村庄规划不符合风景名胜区规划的，应当按照风景名胜区规划进行修改和调整。
条件义务
-/
def check_4527826d65d0_14 : Clause := .duty "已编制的镇总体规划、乡规划、村庄规划不符合风景名胜区规划的" "" "按照风景名胜区规划进行修改和调整"
theorem rule_4527826d65d0_14 (f : Key → Fact) :
    evaluate check_4527826d65d0_14 f = .opposed ↔ Opposed check_4527826d65d0_14 f :=
  opposed_iff _ _
example : probes check_4527826d65d0_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a777d26e6a
原文节选
第二十八条（节选）　经批准在风景名胜区进行电影、电视等拍摄活动的，不得搭建影响、破坏景观或者污染环境的设施。
条件禁止
-/
def check_4527826d65d0_28 : Clause := .ban "经批准在风景名胜区进行电影、电视等拍摄活动的" "" "搭建影响、破坏景观或者污染环境的设施"
theorem rule_4527826d65d0_28 (f : Key → Fact) :
    evaluate check_4527826d65d0_28 f = .opposed ↔ Opposed check_4527826d65d0_28 f :=
  opposed_iff _ _
example : probes check_4527826d65d0_28 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
