import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《中国（重庆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887
原文节选
第五十五条（节选）　本条例下列用语的含义：（一）自由贸易港：是指设在一国（地区）境内关外、货物资金人员进出自由、绝大多数商品免征关税的特定区域，是目前全球开放水平最高的特殊经济功能区。（二）进出口环节的合规成本：是指从事进出口的相关企业为遵守或者符合该国家（地区）进出口贸易有关规定而付出或者承担的成本。
按共同前提逐项核对前两项归属
-/
def check_13bb0ee18277_55 : Rule :=
  ⟨"本条例下列用语的含义", .member, "自由贸易港：是指设在一国（地区）境内关外、货物资金人员进出自由、绝大多数商品免征关税的特定区域，是目前全球开放水平最高的特殊经济功能区", "进出口环节的合规成本：是指从事进出口的相关企业为遵守或者符合该国家（地区）进出口贸易有关规定而付出或者承担的成本"⟩
theorem rule_13bb0ee18277_55 (e : Evidence) (i : Position) :
    review check_13bb0ee18277_55 e i = .listed ↔
    e.applies check_13bb0ee18277_55 i (words check_13bb0ee18277_55 i) = .yes ∧
    e.fact check_13bb0ee18277_55 i (words check_13bb0ee18277_55 i) = .yes :=
  positive_iff check_13bb0ee18277_55 e i
example : tests check_13bb0ee18277_55 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文节选
第六十五条（节选）　高速公路经营企业有下列行为之一的，由公路管理机构责令改正；拒不改正的，处两千元以上两万元以下罚款：（一）未按照规定建立快速清障救援机制，或者未按照标准配备救援车辆、人员及其他设施设备的；（二）未为公路使用人提供短暂休息、如厕、临时停车、饮水、车辆加水等免费服务的；
按共同前提逐项核对前两项归属
-/
def check_bd6e978d743a_65 : Rule :=
  ⟨"高速公路经营企业有下列行为之一的，由公路管理机构责令改正；拒不改正的，处两千元以上两万元以下罚款", .member, "未按照规定建立快速清障救援机制，或者未按照标准配备救援车辆、人员及其他设施设备的", "未为公路使用人提供短暂休息、如厕、临时停车、饮水、车辆加水等免费服务的"⟩
theorem rule_bd6e978d743a_65 (e : Evidence) (i : Position) :
    review check_bd6e978d743a_65 e i = .listed ↔
    e.applies check_bd6e978d743a_65 i (words check_bd6e978d743a_65 i) = .yes ∧
    e.fact check_bd6e978d743a_65 i (words check_bd6e978d743a_65 i) = .yes :=
  positive_iff check_bd6e978d743a_65 e i
example : tests check_bd6e978d743a_65 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文节选
第四十七条（节选）　养老机构应当按照有关服务标准以及养老服务合同约定，为入住老年人提供下列服务：（一）满足日常生活需求的集中住宿、营养膳食、洗涤与清洁卫生等生活照料服务；（二）提供符合老年人居住条件的住房，并配备适合老年人安全保护要求的设施、设备以及用具；
按共同前提逐项核对前两项归属
-/
def check_d1e863f783fb_47 : Rule :=
  ⟨"养老机构应当按照有关服务标准以及养老服务合同约定，为入住老年人提供下列服务", .member, "满足日常生活需求的集中住宿、营养膳食、洗涤与清洁卫生等生活照料服务", "提供符合老年人居住条件的住房，并配备适合老年人安全保护要求的设施、设备以及用具"⟩
theorem rule_d1e863f783fb_47 (e : Evidence) (i : Position) :
    review check_d1e863f783fb_47 e i = .listed ↔
    e.applies check_d1e863f783fb_47 i (words check_d1e863f783fb_47 i) = .yes ∧
    e.fact check_d1e863f783fb_47 i (words check_d1e863f783fb_47 i) = .yes :=
  positive_iff check_d1e863f783fb_47 e i
example : tests check_d1e863f783fb_47 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca743fe309ee
原文节选
第五条（节选）　地质灾害灾情按照人员伤亡、经济损失的大小，分为四个等级：（一）特大型：因灾死亡三十人以上或者直接经济损失一千万元以上的；（二）大型：因灾死亡十人以上不满三十人或者直接经济损失五百万元以上不满一千万元的；
按共同前提逐项核对前两项归属
-/
def check_f7dc296989df_5 : Rule :=
  ⟨"地质灾害灾情按照人员伤亡、经济损失的大小，分为四个等级", .member, "特大型：因灾死亡三十人以上或者直接经济损失一千万元以上的", "大型：因灾死亡十人以上不满三十人或者直接经济损失五百万元以上不满一千万元的"⟩
theorem rule_f7dc296989df_5 (e : Evidence) (i : Position) :
    review check_f7dc296989df_5 e i = .listed ↔
    e.applies check_f7dc296989df_5 i (words check_f7dc296989df_5 i) = .yes ∧
    e.fact check_f7dc296989df_5 i (words check_f7dc296989df_5 i) = .yes :=
  positive_iff check_f7dc296989df_5 e i
example : tests check_f7dc296989df_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第八十四条（节选）　本条例第八十三条所称尚可采取改正措施消除对规划实施影响的违法建设是指:（一）未取得建设工程规划许可证即开工建设，但建设工程设计方案已经城乡规划主管部门审查通过，且建设内容符合或者采取改正措施后符合规划要求的；（二）擅自改变建设工程规划许可证内容进行建设，采取局部拆除等整改措施后符合规划要求的。
按共同前提逐项核对前两项归属
-/
def check_be7bfb6ca5d0_84 : Rule :=
  ⟨"本条例第八十三条所称尚可采取改正措施消除对规划实施影响的违法建设是指", .member, "未取得建设工程规划许可证即开工建设，但建设工程设计方案已经城乡规划主管部门审查通过，且建设内容符合或者采取改正措施后符合规划要求的", "擅自改变建设工程规划许可证内容进行建设，采取局部拆除等整改措施后符合规划要求的"⟩
theorem rule_be7bfb6ca5d0_84 (e : Evidence) (i : Position) :
    review check_be7bfb6ca5d0_84 e i = .listed ↔
    e.applies check_be7bfb6ca5d0_84 i (words check_be7bfb6ca5d0_84 i) = .yes ∧
    e.fact check_be7bfb6ca5d0_84 i (words check_be7bfb6ca5d0_84 i) = .yes :=
  positive_iff check_be7bfb6ca5d0_84 e i
example : tests check_be7bfb6ca5d0_84 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab639165af4
原文节选
第八条（节选）　房地产开发企业资质实行分级审批：（一）一级资质，由市住房城乡建设主管部门初步审查后，转报国务院住房和城乡建设主管部门审批发证；（二）二级资质，由市住房城乡建设主管部门审批发证。
按共同前提逐项核对前两项归属
-/
def check_3f74a22250d8_8 : Rule :=
  ⟨"房地产开发企业资质实行分级审批", .member, "一级资质，由市住房城乡建设主管部门初步审查后，转报国务院住房和城乡建设主管部门审批发证", "二级资质，由市住房城乡建设主管部门审批发证"⟩
theorem rule_3f74a22250d8_8 (e : Evidence) (i : Position) :
    review check_3f74a22250d8_8 e i = .listed ↔
    e.applies check_3f74a22250d8_8 i (words check_3f74a22250d8_8 i) = .yes ∧
    e.fact check_3f74a22250d8_8 i (words check_3f74a22250d8_8 i) = .yes :=
  positive_iff check_3f74a22250d8_8 e i
example : tests check_3f74a22250d8_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4bd34a45efe
原文节选
第三十二条（节选）　危险化学品、矿山、金属冶炼、建筑施工、运输等危险性较高的生产经营单位，按照要求向有关负有安全生产监督管理职责的部门实时、准确、完整地报送下列安全生产数据：（一）安全生产基础情况数据；（二）风险管控和事故隐患排查治理数据；
按共同前提逐项核对前两项归属
-/
def check_a76a38920ba6_32 : Rule :=
  ⟨"危险化学品、矿山、金属冶炼、建筑施工、运输等危险性较高的生产经营单位，按照要求向有关负有安全生产监督管理职责的部门实时、准确、完整地报送下列安全生产数据", .member, "安全生产基础情况数据", "风险管控和事故隐患排查治理数据"⟩
theorem rule_a76a38920ba6_32 (e : Evidence) (i : Position) :
    review check_a76a38920ba6_32 e i = .listed ↔
    e.applies check_a76a38920ba6_32 i (words check_a76a38920ba6_32 i) = .yes ∧
    e.fact check_a76a38920ba6_32 i (words check_a76a38920ba6_32 i) = .yes :=
  positive_iff check_a76a38920ba6_32 e i
example : tests check_a76a38920ba6_32 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
原文节选
第十五条（节选）　文明出行方面，遵守下列行为规范：（一）行人通过路口或者横过道路，靠右走人行横道或者过街设施，不闯红灯，不跨越隔离设施；（二）驾驶车辆礼让行人，让行执行紧急任务的警车、消防车、救护车、工程救险车等优先通行车辆，规范使用灯光、喇叭，低速通过积水路段，避免妨碍他人，不加塞抢道，车内人员不向车外抛撒物品；
按共同前提逐项核对前两项归属
-/
def check_5d1e7e210deb_15 : Rule :=
  ⟨"文明出行方面，遵守下列行为规范", .member, "行人通过路口或者横过道路，靠右走人行横道或者过街设施，不闯红灯，不跨越隔离设施", "驾驶车辆礼让行人，让行执行紧急任务的警车、消防车、救护车、工程救险车等优先通行车辆，规范使用灯光、喇叭，低速通过积水路段，避免妨碍他人，不加塞抢道，车内人员不向车外抛撒物品"⟩
theorem rule_5d1e7e210deb_15 (e : Evidence) (i : Position) :
    review check_5d1e7e210deb_15 e i = .listed ↔
    e.applies check_5d1e7e210deb_15 i (words check_5d1e7e210deb_15 i) = .yes ∧
    e.fact check_5d1e7e210deb_15 i (words check_5d1e7e210deb_15 i) = .yes :=
  positive_iff check_5d1e7e210deb_15 e i
example : tests check_5d1e7e210deb_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市查禁赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ed6821e09
原文节选
第十九条（节选）　本条例关于赌注和输赢金额的界限划定如下：（一）赌注金额界限划定：1、赌注特大是指五百元以上；2、赌注巨大是指一百元以上，五百元以下；3、赌注较大是指二十元以上，一百元以下；（二）输赢金额界限划定：1、输赢金额特大是指五千元以上；2、输赢金额巨大是指二千元以上，五千元以下；3、输赢金额较大是指二百元以上，二千元以下；
按共同前提逐项核对前两项归属
-/
def check_e75967f0f818_19 : Rule :=
  ⟨"本条例关于赌注和输赢金额的界限划定如下", .member, "赌注金额界限划定：1、赌注特大是指五百元以上；2、赌注巨大是指一百元以上，五百元以下；3、赌注较大是指二十元以上，一百元以下", "输赢金额界限划定：1、输赢金额特大是指五千元以上；2、输赢金额巨大是指二千元以上，五千元以下；3、输赢金额较大是指二百元以上，二千元以下"⟩
theorem rule_e75967f0f818_19 (e : Evidence) (i : Position) :
    review check_e75967f0f818_19 e i = .listed ↔
    e.applies check_e75967f0f818_19 i (words check_e75967f0f818_19 i) = .yes ∧
    e.fact check_e75967f0f818_19 i (words check_e75967f0f818_19 i) = .yes :=
  positive_iff check_e75967f0f818_19 e i
example : tests check_e75967f0f818_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb72cee30f00
原文节选
第三十条（节选）　经批准的生产用火或者工程用火，作业时应当在三级以下风力、森林火险等级三级以下，并采取下列防火措施：（一）开设平均树高一点五倍以上宽度的防火隔离带；（二）确定用火负责人；
按共同前提逐项核对前两项归属
-/
def check_d4537728a74d_30 : Rule :=
  ⟨"经批准的生产用火或者工程用火，作业时应当在三级以下风力、森林火险等级三级以下，并采取下列防火措施", .member, "开设平均树高一点五倍以上宽度的防火隔离带", "确定用火负责人"⟩
theorem rule_d4537728a74d_30 (e : Evidence) (i : Position) :
    review check_d4537728a74d_30 e i = .listed ↔
    e.applies check_d4537728a74d_30 i (words check_d4537728a74d_30 i) = .yes ∧
    e.fact check_d4537728a74d_30 i (words check_d4537728a74d_30 i) = .yes :=
  positive_iff check_d4537728a74d_30 e i
example : tests check_d4537728a74d_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市民用航空条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6d5f1ea1f26
原文节选
第二十二条（节选）　运输机场地区禁止下列违反场容环境和公共秩序管理规定的行为：（一）建筑工地不设置护栏或者不作遮挡，随意倾倒、抛撒、堆放建筑垃圾或者竣工后不及时清理、平整场地；（二）违法排放废水、废气、烟尘、粉尘等有毒、有害物质；
按共同前提逐项核对前两项归属
-/
def check_aeaff8dfa986_22 : Rule :=
  ⟨"运输机场地区禁止下列违反场容环境和公共秩序管理规定的行为", .member, "建筑工地不设置护栏或者不作遮挡，随意倾倒、抛撒、堆放建筑垃圾或者竣工后不及时清理、平整场地", "违法排放废水、废气、烟尘、粉尘等有毒、有害物质"⟩
theorem rule_aeaff8dfa986_22 (e : Evidence) (i : Position) :
    review check_aeaff8dfa986_22 e i = .listed ↔
    e.applies check_aeaff8dfa986_22 i (words check_aeaff8dfa986_22 i) = .yes ∧
    e.fact check_aeaff8dfa986_22 i (words check_aeaff8dfa986_22 i) = .yes :=
  positive_iff check_aeaff8dfa986_22 e i
example : tests check_aeaff8dfa986_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c8b1442fd
原文节选
第四十条（节选）　违反本条例规定，血站有下列行为之一的，由卫生计生行政部门责令改正；情节严重的，对负有责任的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任：（一）泄露献血者隐私；（二）未按照规定履行信息公开义务；
按共同前提逐项核对前两项归属
-/
def check_fb96d22bf72a_40 : Rule :=
  ⟨"违反本条例规定，血站有下列行为之一的，由卫生计生行政部门责令改正；情节严重的，对负有责任的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任", .member, "泄露献血者隐私", "未按照规定履行信息公开义务"⟩
theorem rule_fb96d22bf72a_40 (e : Evidence) (i : Position) :
    review check_fb96d22bf72a_40 e i = .listed ↔
    e.applies check_fb96d22bf72a_40 i (words check_fb96d22bf72a_40 i) = .yes ∧
    e.fact check_fb96d22bf72a_40 i (words check_fb96d22bf72a_40 i) = .yes :=
  positive_iff check_fb96d22bf72a_40 e i
example : tests check_fb96d22bf72a_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第六十三条（节选）　下列行为产生噪声污染的，由公安机关进行管理：（一）在城区街道、广场、公园等公共场所和居民区、住宅内举行产生较大音量的集会、聚会、聚餐、娱乐、健身、悼念、饲养动物等活动；（二）在城区非固定场所从事商业经营或者在噪声敏感建筑物集中区域使用高音喇叭或者其他高音响器材；
按共同前提逐项核对前两项归属
-/
def check_35b3ceb95a12_63 : Rule :=
  ⟨"下列行为产生噪声污染的，由公安机关进行管理", .member, "在城区街道、广场、公园等公共场所和居民区、住宅内举行产生较大音量的集会、聚会、聚餐、娱乐、健身、悼念、饲养动物等活动", "在城区非固定场所从事商业经营或者在噪声敏感建筑物集中区域使用高音喇叭或者其他高音响器材"⟩
theorem rule_35b3ceb95a12_63 (e : Evidence) (i : Position) :
    review check_35b3ceb95a12_63 e i = .listed ↔
    e.applies check_35b3ceb95a12_63 i (words check_35b3ceb95a12_63 i) = .yes ∧
    e.fact check_35b3ceb95a12_63 i (words check_35b3ceb95a12_63 i) = .yes :=
  positive_iff check_35b3ceb95a12_63 e i
example : tests check_35b3ceb95a12_63 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第八十四条（节选）　实行排污许可管理的企业事业单位和其他生产经营者、危险化学品单位、辐射工作单位等生态环境风险隐患单位是生态环境风险防范的责任主体，应当按照以下规定落实生态环境风险防范措施：（一）建立生态环境安全管理制度，定期排查治理生态环境污染事故与辐射事故隐患，建立隐患排查治理台账，定期检测、维护有关报警装置、应急设施设备，确保正常使用，并向生态环境主管部门报告风险防控情况；（二）进行生态环境风险评估，编制突发生态环境事件应急预案，将评估报告和应急预案报当地生态环境主管部门备案，并根据生态环境风险评估情况完成隐患整改；
按共同前提逐项核对前两项归属
-/
def check_35b3ceb95a12_84 : Rule :=
  ⟨"实行排污许可管理的企业事业单位和其他生产经营者、危险化学品单位、辐射工作单位等生态环境风险隐患单位是生态环境风险防范的责任主体，应当按照以下规定落实生态环境风险防范措施", .member, "建立生态环境安全管理制度，定期排查治理生态环境污染事故与辐射事故隐患，建立隐患排查治理台账，定期检测、维护有关报警装置、应急设施设备，确保正常使用，并向生态环境主管部门报告风险防控情况", "进行生态环境风险评估，编制突发生态环境事件应急预案，将评估报告和应急预案报当地生态环境主管部门备案，并根据生态环境风险评估情况完成隐患整改"⟩
theorem rule_35b3ceb95a12_84 (e : Evidence) (i : Position) :
    review check_35b3ceb95a12_84 e i = .listed ↔
    e.applies check_35b3ceb95a12_84 i (words check_35b3ceb95a12_84 i) = .yes ∧
    e.fact check_35b3ceb95a12_84 i (words check_35b3ceb95a12_84 i) = .yes :=
  positive_iff check_35b3ceb95a12_84 e i
example : tests check_35b3ceb95a12_84 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865fef424d3
原文节选
第六条（节选）　禁毒委员会的主要职责是：（一）制定本地区的禁毒措施和禁毒工作规划、年度计划；（二）协调解决本地区禁毒工作的重大问题；
按共同前提逐项核对前两项归属
-/
def check_ed1e06f43f4a_6 : Rule :=
  ⟨"禁毒委员会的主要职责是", .member, "制定本地区的禁毒措施和禁毒工作规划、年度计划", "协调解决本地区禁毒工作的重大问题"⟩
theorem rule_ed1e06f43f4a_6 (e : Evidence) (i : Position) :
    review check_ed1e06f43f4a_6 e i = .listed ↔
    e.applies check_ed1e06f43f4a_6 i (words check_ed1e06f43f4a_6 i) = .yes ∧
    e.fact check_ed1e06f43f4a_6 i (words check_ed1e06f43f4a_6 i) = .yes :=
  positive_iff check_ed1e06f43f4a_6 e i
example : tests check_ed1e06f43f4a_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865fef424d3
原文节选
第三十三条（节选）　乡（镇）人民政府、街道办事处和社区戒毒工作小组采取以下措施管理、帮助社区戒毒人员：（一）戒毒知识辅导；（二）教育、劝诫；
按共同前提逐项核对前两项归属
-/
def check_ed1e06f43f4a_33 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处和社区戒毒工作小组采取以下措施管理、帮助社区戒毒人员", .member, "戒毒知识辅导", "教育、劝诫"⟩
theorem rule_ed1e06f43f4a_33 (e : Evidence) (i : Position) :
    review check_ed1e06f43f4a_33 e i = .listed ↔
    e.applies check_ed1e06f43f4a_33 i (words check_ed1e06f43f4a_33 i) = .yes ∧
    e.fact check_ed1e06f43f4a_33 i (words check_ed1e06f43f4a_33 i) = .yes :=
  positive_iff check_ed1e06f43f4a_33 e i
example : tests check_ed1e06f43f4a_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865fef424d3
原文节选
第三十四条（节选）　社区戒毒工作人员履行以下职责：（一）制定社区戒毒人员的帮教和戒毒计划；（二）掌控社区戒毒人员动态，督促社区戒毒人员履行社区戒毒协议；
按共同前提逐项核对前两项归属
-/
def check_ed1e06f43f4a_34 : Rule :=
  ⟨"社区戒毒工作人员履行以下职责", .member, "制定社区戒毒人员的帮教和戒毒计划", "掌控社区戒毒人员动态，督促社区戒毒人员履行社区戒毒协议"⟩
theorem rule_ed1e06f43f4a_34 (e : Evidence) (i : Position) :
    review check_ed1e06f43f4a_34 e i = .listed ↔
    e.applies check_ed1e06f43f4a_34 i (words check_ed1e06f43f4a_34 i) = .yes ∧
    e.fact check_ed1e06f43f4a_34 i (words check_ed1e06f43f4a_34 i) = .yes :=
  positive_iff check_ed1e06f43f4a_34 e i
example : tests check_ed1e06f43f4a_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市蚕种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128696d962809
原文节选
第十八条（节选）　普通蚕种生产单位应具备以下条件：（一）有相应的蚕房设备及蚕种繁殖的环境条件；（二）有相应的技术人员和熟练工人；
按共同前提逐项核对前两项归属
-/
def check_bc4b0a915e8e_18 : Rule :=
  ⟨"普通蚕种生产单位应具备以下条件", .member, "有相应的蚕房设备及蚕种繁殖的环境条件", "有相应的技术人员和熟练工人"⟩
theorem rule_bc4b0a915e8e_18 (e : Evidence) (i : Position) :
    review check_bc4b0a915e8e_18 e i = .listed ↔
    e.applies check_bc4b0a915e8e_18 i (words check_bc4b0a915e8e_18 i) = .yes ∧
    e.fact check_bc4b0a915e8e_18 i (words check_bc4b0a915e8e_18 i) = .yes :=
  positive_iff check_bc4b0a915e8e_18 e i
example : tests check_bc4b0a915e8e_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019ff47326b03423
原文节选
第五十条（节选）　社会工作服务机构可以为实施严重不良行为的未成年人、未成年犯罪嫌疑人、未成年被告人、未成年罪犯以及未成年被害人依法提供下列司法社会服务：（一）附条件不起诉考察帮教、社会调查、合适成年人到场、心理辅导、法庭教育、社会观护、行为矫治、被害人救助等；（二）拘留所、看守所、未成年犯管教所、戒毒所等场所的矫治教育；
按共同前提逐项核对前两项归属
-/
def check_da9d7d22325c_50 : Rule :=
  ⟨"社会工作服务机构可以为实施严重不良行为的未成年人、未成年犯罪嫌疑人、未成年被告人、未成年罪犯以及未成年被害人依法提供下列司法社会服务", .member, "附条件不起诉考察帮教、社会调查、合适成年人到场、心理辅导、法庭教育、社会观护、行为矫治、被害人救助等", "拘留所、看守所、未成年犯管教所、戒毒所等场所的矫治教育"⟩
theorem rule_da9d7d22325c_50 (e : Evidence) (i : Position) :
    review check_da9d7d22325c_50 e i = .listed ↔
    e.applies check_da9d7d22325c_50 i (words check_da9d7d22325c_50 i) = .yes ∧
    e.fact check_da9d7d22325c_50 i (words check_da9d7d22325c_50 i) = .yes :=
  positive_iff check_da9d7d22325c_50 e i
example : tests check_da9d7d22325c_50 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
