import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《本溪市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef2aff5798c
原文节选
第十五条（节选）　按照下列情形确定责任主体：（一）因依法批准的建设活动造成山体破损的，由建设单位负责修复治理；（二）因违法行为造成山体破损的，由造成破损的单位和个人负责修复治理；（三）责任主体无法确定或者因自然原因导致山体破损，确需修复治理的，由市、区人民政府有计划地组织修复治理。
按项核对办理规定
-/
def check_3672ba66ac04_15 : Rule :=
  ⟨"按照下列情形确定责任主体：", .standard, ["因依法批准的建设活动造成山体破损的，由建设单位负责修复治理", "因违法行为造成山体破损的，由造成破损的单位和个人负责修复治理", "责任主体无法确定或者因自然原因导致山体破损，确需修复治理的，由市、区人民政府有计划地组织修复治理"]⟩
theorem rule_3672ba66ac04_15 (i : Nat) (e : Evidence) :
    review check_3672ba66ac04_15 i e = positive check_3672ba66ac04_15.mode ↔
    e.scope check_3672ba66ac04_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3672ba66ac04_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3672ba66ac04_15 i e
example : tests check_3672ba66ac04_15 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《本溪市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8e59b4f08db
原文节选
第六条（节选）　下列重大事项，应当征求市人大常委会意见后，按照审批权限报请批准，并抄报市人大常委会备案:（一）市人民政府机构改革方案及其工作部门的设立、变更或者撤销；（二）县（区）、乡（镇、街道办事处）行政区划的调整和名称变更及民族自治地方建立、变动的方案；（三）人民群众普遍关注的、对经济社会发展和生态环境有重大影响的、需要由国务院或省人民政府及其有关部门审批的重大建设项目；（四）市人民政府、市监察委员会、市中级人民法院、市人民检察院以及县（区）人大常委会出台的规范性文件；（五）与外国城市缔结友好关系的事项；（六）法律、法规规定应当征求市人大常委会意见后，按照审批权限报请批准，并抄报市人大常委会的其他事项。
按项核对办理要求
-/
def check_e38eebb4a9e8_6 : Rule :=
  ⟨"下列重大事项，应当征求市人大常委会意见后，按照审批权限报请批准，并抄报市人大常委会备案:", .duty, ["市人民政府机构改革方案及其工作部门的设立、变更或者撤销", "县（区）、乡（镇、街道办事处）行政区划的调整和名称变更及民族自治地方建立、变动的方案", "人民群众普遍关注的、对经济社会发展和生态环境有重大影响的、需要由国务院或省人民政府及其有关部门审批的重大建设项目", "市人民政府、市监察委员会、市中级人民法院、市人民检察院以及县（区）人大常委会出台的规范性文件", "与外国城市缔结友好关系的事项", "法律、法规规定应当征求市人大常委会意见后，按照审批权限报请批准，并抄报市人大常委会的其他事项"]⟩
theorem rule_e38eebb4a9e8_6 (i : Nat) (e : Evidence) :
    review check_e38eebb4a9e8_6 i e = positive check_e38eebb4a9e8_6.mode ↔
    e.scope check_e38eebb4a9e8_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e38eebb4a9e8_6 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e38eebb4a9e8_6 i e
example : tests check_e38eebb4a9e8_6 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《本溪市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b56ea1aac
原文节选
第十六条（节选）　下列国有非住宅房产交易必须报有批准权的人民政府批准后方可交易：（一）政府投资或补贴修建的房产；（二）国有企业需要交易的房产；（三）代管的国有房产和拨用房产。
按项核对办理要求
-/
def check_20d1ccc376ad_16 : Rule :=
  ⟨"下列国有非住宅房产交易必须报有批准权的人民政府批准后方可交易：", .duty, ["政府投资或补贴修建的房产", "国有企业需要交易的房产", "代管的国有房产和拨用房产"]⟩
theorem rule_20d1ccc376ad_16 (i : Nat) (e : Evidence) :
    review check_20d1ccc376ad_16 i e = positive check_20d1ccc376ad_16.mode ↔
    e.scope check_20d1ccc376ad_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_20d1ccc376ad_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_20d1ccc376ad_16 i e
example : tests check_20d1ccc376ad_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《本溪市城市规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124
原文节选
第三十六条（节选）　市、自治县城市规划行政主管部门依据城市规划按下列程序核发《建设工程规划许可证》：（一）核定建设工程申请及相应的文件、图纸、资料齐全有效；（二）征询和协调有关部门对建设工程配套条件的意见；（三）提出规划设计要求，核发《规划设计条件通知单》；（四）审查初步设计方案；（五）确认准予施工的平面图、立面图、管网综合图和庭院绿化图等图纸；（六）核发《建设工程规划许可证》，并按规定收取规划管理费。
按项核对办理规定
-/
def check_2665932de1b0_36 : Rule :=
  ⟨"市、自治县城市规划行政主管部门依据城市规划按下列程序核发《建设工程规划许可证》：", .standard, ["核定建设工程申请及相应的文件、图纸、资料齐全有效", "征询和协调有关部门对建设工程配套条件的意见", "提出规划设计要求，核发《规划设计条件通知单》", "审查初步设计方案", "确认准予施工的平面图、立面图、管网综合图和庭院绿化图等图纸", "核发《建设工程规划许可证》，并按规定收取规划管理费"]⟩
theorem rule_2665932de1b0_36 (i : Nat) (e : Evidence) :
    review check_2665932de1b0_36 i e = positive check_2665932de1b0_36.mode ↔
    e.scope check_2665932de1b0_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2665932de1b0_36 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2665932de1b0_36 i e
example : tests check_2665932de1b0_36 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《本溪市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f7a07e772240e
原文节选
第二十三条（节选）　农村劳动者进城就业，享有下列与城镇劳动者平等的劳动权利：（一）就业和选择职业；（二）依法签订和要求履行劳动合同；（三）获取劳动报酬和实现同工同酬；（四）参加社会保险，享受待遇；（五）免费获得公共就业服务；（六）获得职业教育和培训，并按规定享受政府培训补贴；（七）自主创业、自谋职业人员依法享有相关政策扶持；（八）城镇劳动者享有的其他权利。
按项核对权利行使
-/
def check_95bc22e31300_23 : Rule :=
  ⟨"农村劳动者进城就业，享有下列与城镇劳动者平等的劳动权利：", .right, ["就业和选择职业", "依法签订和要求履行劳动合同", "获取劳动报酬和实现同工同酬", "参加社会保险，享受待遇", "免费获得公共就业服务", "获得职业教育和培训，并按规定享受政府培训补贴", "自主创业、自谋职业人员依法享有相关政策扶持", "城镇劳动者享有的其他权利"]⟩
theorem rule_95bc22e31300_23 (i : Nat) (e : Evidence) :
    review check_95bc22e31300_23 i e = positive check_95bc22e31300_23.mode ↔
    e.scope check_95bc22e31300_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_95bc22e31300_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_95bc22e31300_23 i e
example : tests check_95bc22e31300_23 =
    [.badIndex, .badIndex, .rightMatch, .rightMatch, .notMatched, .notMatched, .rightMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《本溪市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280319db44c0
原文节选
第十六条（节选）　市政设施的养护、维修责任，按照下列规定确定：（一）政府投资（含单位和个人捐资）建设的市政设施，由市政设施管理机构负责，已经出让经营权的，在经营期内按照经营协议确定；（二）单位或者个人投资建设的市政设施，由产权人负责，接受市政设施行政主管部门的管理；（三）正在开发建设或者尚未移交的市政设施，由开发建设单位负责。
按项核对办理规定
-/
def check_e302e78354fc_16 : Rule :=
  ⟨"市政设施的养护、维修责任，按照下列规定确定：", .standard, ["政府投资（含单位和个人捐资）建设的市政设施，由市政设施管理机构负责，已经出让经营权的，在经营期内按照经营协议确定", "单位或者个人投资建设的市政设施，由产权人负责，接受市政设施行政主管部门的管理", "正在开发建设或者尚未移交的市政设施，由开发建设单位负责"]⟩
theorem rule_e302e78354fc_16 (i : Nat) (e : Evidence) :
    review check_e302e78354fc_16 i e = positive check_e302e78354fc_16.mode ↔
    e.scope check_e302e78354fc_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e302e78354fc_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e302e78354fc_16 i e
example : tests check_e302e78354fc_16 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《本溪市枫树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaf01490a8d
原文节选
第十三条（节选）　挂牌保护的枫树应当重点保护，除本条例第十一条规定的整治行为外，还应当整治下列行为：（一）向挂牌枫树旁排放污染物、采石取沙、使用明火等行为,破坏其生长环境的;（二）损坏枫树保护标识和保护设施的。
按项核对办理要求
-/
def check_3a9ad7149e42_13 : Rule :=
  ⟨"挂牌保护的枫树应当重点保护，除本条例第十一条规定的整治行为外，还应当整治下列行为：", .duty, ["向挂牌枫树旁排放污染物、采石取沙、使用明火等行为,破坏其生长环境的", "损坏枫树保护标识和保护设施的"]⟩
theorem rule_3a9ad7149e42_13 (i : Nat) (e : Evidence) :
    review check_3a9ad7149e42_13 i e = positive check_3a9ad7149e42_13.mode ↔
    e.scope check_3a9ad7149e42_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3a9ad7149e42_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3a9ad7149e42_13 i e
example : tests check_3a9ad7149e42_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《本溪市森林资源流转条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42891343a
原文节选
第八条（节选）　集体所有的森林资源，由集体经济组织按照下列程序进行流转：（一）可以委托有资质的评估机构评估；（二）公布森林资源流转方案；（三）提交村民集体表决同意；（四）森林资源流转受让方为农民集体经济组织以外的单位和个人的，应当报经乡（镇）人民政府或县（区）人民政府委托的涉农街道办事处批准；（五）签订森林资源流转合同；（六）向县（区）林业行政主管部门申请办理林权变更登记。
按项核对办理规定
-/
def check_f68e13a011d1_8 : Rule :=
  ⟨"集体所有的森林资源，由集体经济组织按照下列程序进行流转：", .standard, ["可以委托有资质的评估机构评估", "公布森林资源流转方案", "提交村民集体表决同意", "森林资源流转受让方为农民集体经济组织以外的单位和个人的，应当报经乡（镇）人民政府或县（区）人民政府委托的涉农街道办事处批准", "签订森林资源流转合同", "向县（区）林业行政主管部门申请办理林权变更登记"]⟩
theorem rule_f68e13a011d1_8 (i : Nat) (e : Evidence) :
    review check_f68e13a011d1_8 i e = positive check_f68e13a011d1_8.mode ↔
    e.scope check_f68e13a011d1_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f68e13a011d1_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f68e13a011d1_8 i e
example : tests check_f68e13a011d1_8 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《本溪市森林资源流转条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42891343a
原文节选
第九条（节选）　集体所有的森林资源流转，由农民集体按照下列规定表决通过：（一）属于村农民集体所有的，经本集体经济组织成员的村民会议三分之二以上的成员或者三分之二以上村民代表的同意。（二）属于村民小组所有的，经村民小组三分之二以上村民的同意。（三）属于乡（镇）农民集体所有的，经相关集体经济组织成员的村民会议三分之二以上的成员或者三分之二以上村民代表的同意。
按项核对办理规定
-/
def check_f68e13a011d1_9 : Rule :=
  ⟨"集体所有的森林资源流转，由农民集体按照下列规定表决通过：", .standard, ["属于村农民集体所有的，经本集体经济组织成员的村民会议三分之二以上的成员或者三分之二以上村民代表的同意", "属于村民小组所有的，经村民小组三分之二以上村民的同意", "属于乡（镇）农民集体所有的，经相关集体经济组织成员的村民会议三分之二以上的成员或者三分之二以上村民代表的同意"]⟩
theorem rule_f68e13a011d1_9 (i : Nat) (e : Evidence) :
    review check_f68e13a011d1_9 i e = positive check_f68e13a011d1_9.mode ↔
    e.scope check_f68e13a011d1_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f68e13a011d1_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f68e13a011d1_9 i e
example : tests check_f68e13a011d1_9 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《本溪市森林资源流转条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42891343a
原文节选
第十七条（节选）　林权权利人以森林资源抵押、担保的，应当持下列资料到所在地林业行政主管部门办理抵押、担保登记，由林业行政主管部门向林权权利人出具林权他项权证：（一）林权权利人身份证明；（二）森林资源林权证明；（三）抵押、担保合同；（四）森林资源资产评估报告；（五）共有权利人同意的公证文书。
按项核对办理要求
-/
def check_f68e13a011d1_17 : Rule :=
  ⟨"林权权利人以森林资源抵押、担保的，应当持下列资料到所在地林业行政主管部门办理抵押、担保登记，由林业行政主管部门向林权权利人出具林权他项权证：", .duty, ["林权权利人身份证明", "森林资源林权证明", "抵押、担保合同", "森林资源资产评估报告", "共有权利人同意的公证文书"]⟩
theorem rule_f68e13a011d1_17 (i : Nat) (e : Evidence) :
    review check_f68e13a011d1_17 i e = positive check_f68e13a011d1_17.mode ↔
    e.scope check_f68e13a011d1_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f68e13a011d1_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f68e13a011d1_17 i e
example : tests check_f68e13a011d1_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《本溪市森林采伐更新管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d763892b84d6a
原文节选
第十条（节选）　林木采伐许可证按照下列规定权限核发：（一）林业企业事业单位采伐其经营的森林和林木，由县级以上人民政府林业主管部门核发采伐许可证；（二）集体所有制单位采伐自有的森林和林木，农村居民采伐承包山的林木，由所在地的县级人民政府林业主管部门核发采伐许可证；（三）农村居民采伐自留山和个人承包集体林地上的林木由所在地的县级人民政府林业主管部门或者其委托的乡镇人民政府核发采伐许可证。
按项核对办理规定
-/
def check_fcf47e6b22a1_10 : Rule :=
  ⟨"林木采伐许可证按照下列规定权限核发：", .standard, ["林业企业事业单位采伐其经营的森林和林木，由县级以上人民政府林业主管部门核发采伐许可证", "集体所有制单位采伐自有的森林和林木，农村居民采伐承包山的林木，由所在地的县级人民政府林业主管部门核发采伐许可证", "农村居民采伐自留山和个人承包集体林地上的林木由所在地的县级人民政府林业主管部门或者其委托的乡镇人民政府核发采伐许可证"]⟩
theorem rule_fcf47e6b22a1_10 (i : Nat) (e : Evidence) :
    review check_fcf47e6b22a1_10 i e = positive check_fcf47e6b22a1_10.mode ↔
    e.scope check_fcf47e6b22a1_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fcf47e6b22a1_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_fcf47e6b22a1_10 i e
example : tests check_fcf47e6b22a1_10 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《本溪市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb2eab3c1d
原文节选
第十条（节选）　禁止在下列地区建造坟墓：（一）耕地、林地；（二）城市公园、风景名胜区和文物保护区；（三）水库及河流堤坝附近和水源保护区；（四）铁路、公路主干线两侧。
按项核对明列禁止
-/
def check_8e4aec44149c_10 : Rule :=
  ⟨"禁止在下列地区建造坟墓：", .ban, ["耕地、林地", "城市公园、风景名胜区和文物保护区", "水库及河流堤坝附近和水源保护区", "铁路、公路主干线两侧"]⟩
theorem rule_8e4aec44149c_10 (i : Nat) (e : Evidence) :
    review check_8e4aec44149c_10 i e = positive check_8e4aec44149c_10.mode ↔
    e.scope check_8e4aec44149c_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8e4aec44149c_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8e4aec44149c_10 i e
example : tests check_8e4aec44149c_10 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《本溪市水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8
原文节选
第三十八条（节选）　禁止采取以下规避监管的方式排放水污染物：（一）私设暗管、暗渠、暗沟；（二）将废水进行稀释后排放；（三）将废水通过槽车、储水罐等运输工具或者容器转移、非法倾倒；（四）在雨污管道分离后利用雨水管道排放污水；（五）其他擅自改变污水处理方式、不经法定排放口排放废水的行为。
按项核对明列禁止
-/
def check_cc71a3922a2c_38 : Rule :=
  ⟨"禁止采取以下规避监管的方式排放水污染物：", .ban, ["私设暗管、暗渠、暗沟", "将废水进行稀释后排放", "将废水通过槽车、储水罐等运输工具或者容器转移、非法倾倒", "在雨污管道分离后利用雨水管道排放污水", "其他擅自改变污水处理方式、不经法定排放口排放废水的行为"]⟩
theorem rule_cc71a3922a2c_38 (i : Nat) (e : Evidence) :
    review check_cc71a3922a2c_38 i e = positive check_cc71a3922a2c_38.mode ↔
    e.scope check_cc71a3922a2c_38.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cc71a3922a2c_38 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_cc71a3922a2c_38 i e
example : tests check_cc71a3922a2c_38 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文节选
第十八条（节选）　房屋所有权人为业主，业主在物业管理活动中，享有下列权利：（一）按照物业服务合同的约定，接受物业服务企业提供的服务；（二）提议召开业主大会会议，并就物业管理的有关事项提出建议；（三）提出制定和修改管理规约、业主大会议事规则的建议；（四）参加业主大会会议，行使投票权；（五）选举业主委员会成员，并享有被选举权；（六）监督业主委员会的工作；（七）监督物业服务企业履行物业服务合同；（八）对物业共用部位、共用设施设备和相关场地使用情况享有知情权和监督权；（九）监督专项维修资金的管理和使用；（十）法律、法规规定的其他权利。
按项核对权利行使
-/
def check_aebbb4524b01_18 : Rule :=
  ⟨"房屋所有权人为业主，业主在物业管理活动中，享有下列权利：", .right, ["按照物业服务合同的约定，接受物业服务企业提供的服务", "提议召开业主大会会议，并就物业管理的有关事项提出建议", "提出制定和修改管理规约、业主大会议事规则的建议", "参加业主大会会议，行使投票权", "选举业主委员会成员，并享有被选举权", "监督业主委员会的工作", "监督物业服务企业履行物业服务合同", "对物业共用部位、共用设施设备和相关场地使用情况享有知情权和监督权", "监督专项维修资金的管理和使用", "法律、法规规定的其他权利"]⟩
theorem rule_aebbb4524b01_18 (i : Nat) (e : Evidence) :
    review check_aebbb4524b01_18 i e = positive check_aebbb4524b01_18.mode ↔
    e.scope check_aebbb4524b01_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_aebbb4524b01_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_aebbb4524b01_18 i e
example : tests check_aebbb4524b01_18 =
    [.badIndex, .badIndex, .rightMatch, .rightMatch, .notMatched, .notMatched, .rightMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文节选
第三十六条（节选）　鼓励利用下列资源建设生态文化示范基地：（一）世界文化（自然）遗产；（二）大型水库和重点河流；（三）森林公园、地质公园、自然保护区、风景名胜区；（四）图书馆、博物馆、文化馆。
按项核对政策支持
-/
def check_bc8565d3c73d_36 : Rule :=
  ⟨"鼓励利用下列资源建设生态文化示范基地：", .support, ["世界文化（自然）遗产", "大型水库和重点河流", "森林公园、地质公园、自然保护区、风景名胜区", "图书馆、博物馆、文化馆"]⟩
theorem rule_bc8565d3c73d_36 (i : Nat) (e : Evidence) :
    review check_bc8565d3c73d_36 i e = positive check_bc8565d3c73d_36.mode ↔
    e.scope check_bc8565d3c73d_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bc8565d3c73d_36 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bc8565d3c73d_36 i e
example : tests check_bc8565d3c73d_36 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《本溪市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130181145476af196a
原文节选
第十四条（节选）　管理责任人按照下列规定确定：（一）机关、企业事业单位、社会团体以及其他组织的办公和生产经营场所，本单位为管理责任人；（二）实行物业管理的住宅小区，物业服务企业为管理责任人；（三）道路、广场、公园、公共绿地、公共水域等公共场所，管理单位或者其委托的单位为管理责任人；（四）火车站、客运站、轨道交通站点、旅游、文化、体育、娱乐、商业等公共场所，经营管理单位为管理责任人；（五）建设工地的施工现场，施工单位为管理责任人。
按项核对办理规定
-/
def check_b347e2929cd9_14 : Rule :=
  ⟨"管理责任人按照下列规定确定：", .standard, ["机关、企业事业单位、社会团体以及其他组织的办公和生产经营场所，本单位为管理责任人", "实行物业管理的住宅小区，物业服务企业为管理责任人", "道路、广场、公园、公共绿地、公共水域等公共场所，管理单位或者其委托的单位为管理责任人", "火车站、客运站、轨道交通站点、旅游、文化、体育、娱乐、商业等公共场所，经营管理单位为管理责任人", "建设工地的施工现场，施工单位为管理责任人"]⟩
theorem rule_b347e2929cd9_14 (i : Nat) (e : Evidence) :
    review check_b347e2929cd9_14 i e = positive check_b347e2929cd9_14.mode ↔
    e.scope check_b347e2929cd9_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b347e2929cd9_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b347e2929cd9_14 i e
example : tests check_b347e2929cd9_14 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
