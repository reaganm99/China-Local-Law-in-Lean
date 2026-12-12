import LocalLaw.Criteria

/- 核对范围限于文中标出的适用句或编号清单。原文按版本定位，尚未逐条人工复核。
地域按省级地区和市州的规范全称输入，省级立法不限定下属城市。地域指法条要求的联系地点。
事项由外部按完整描述核定，other 仅表示转引条款所说的其他规定是否存在。
清单依次输入第（一）项到最后一项。义务项输入是否履行，禁止项输入行为是否发生，情形项输入是否成立。
适用主体、各项例外、多个行为之间的关系及法律后果另核。条件不适用填 exempt，尚未核实填 unknown。
clear 只表示在适用项中未找到确定的未履行项、禁止行为或触发情形，且没有未知项。
-/

namespace LocalLaw.Supplement
open LocalLaw.Criteria

/- 《齐齐哈尔市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b9360c8f405e
原文
第二条　本市行政区域内的住宅物业管理（以下简称物业管理）以及相关监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内的住宅物业管理（以下简称物业管理）以及相关监督管理活动，适用本条例。」
-/
def domain_03e880ae9453_2 : Domain := ⟨"黑龙江省", "齐齐哈尔市", "的住宅物业管理（以下简称物业管理）以及相关监督管理活动", false⟩
def check_03e880ae9453_2 := route domain_03e880ae9453_2
theorem rule_03e880ae9453_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_03e880ae9453_2 p c fact other = .included ↔ territory domain_03e880ae9453_2 p c ∧
    fact domain_03e880ae9453_2.subject = .yes ∧ (domain_03e880ae9453_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_03e880ae9453_2 p c fact other
example : check_03e880ae9453_2 "黑龙江省" "齐齐哈尔市" (fun _ => .yes) .no = .included := by decide
example : check_03e880ae9453_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_03e880ae9453_2 "黑龙江省" "齐齐哈尔市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《齐齐哈尔市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4acf8e12c02
原文
第十三条　再生资源回收站（点）经营者应当遵守下列规定：
（一）再生资源回收站（点）应当符合环境卫生和环境保护规定；
（二）回收再生资源应当保持周围环境整洁干净，不得在回收站（点）外堆放物品、焚烧废弃物；
（三）不得在回收站（点）内外从事任何形式的加工生产作业；
（四）有必要的防扩散、防渗漏设施，不得影响周围环境；
（五）不得擅自变更再生资源回收站（点）的设置位置；
（六）执行消防、治安等管理规定，配备必要的消防设施，确保安全经营；
（七）不得有违反法律、法规的其他行为。
分项义务 · 「再生资源回收站（点）经营者应当遵守下列规定：」
-/
def check_e06515dc428c_13 := review .obligation 7
theorem rule_e06515dc428c_13 (xs : List Item) :
    check_e06515dc428c_13 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_e06515dc428c_13 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_e06515dc428c_13 (List.replicate 7 .yes) = .clear := by decide
example : check_e06515dc428c_13 (List.replicate 7 .unknown) = .pending := by decide
example : check_e06515dc428c_13 (List.replicate 6 .no) = .wrongCount := by decide

/- 《齐齐哈尔市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4acf8e12c02
原文
第二十条　再生资源经营者从事寄卖和调剂旧物经营活动必须遵守下列规定：
（一）遵守国家法律、法规和规章，不得收赃、窝赃、销赃；
（二）按照批准的经营范围经营，建立登记、查验、保管等规章制度，设有物资保管库房（场地）和必要的安全设备；
（三）收购生产性废旧金属，寄卖、调剂贵重物品时，应当查验出售者证明以及有关材料并且对出售单位的名称，出售、寄卖人的姓名、住址、身份证号码以及物品的名称、数量、规格、新旧程度等情况如实进行登记，登记资料应当保存一年以上；
（四）禁止收购、寄卖未成年人所持的贵重物品；
（五）收购、寄卖物品时，发现违禁物品和公安机关查控的人和物以及其他可疑情况的，及时报告公安机关；
（六）发现可疑物品应当及时报告公安机关；
（七）对公安机关下发的协查单，应当指定专人负责登记保管并且及时传阅和查对，不得泄密和丢失。
分项义务 · 「再生资源经营者从事寄卖和调剂旧物经营活动必须遵守下列规定：」
-/
def check_e06515dc428c_20 := review .obligation 7
theorem rule_e06515dc428c_20 (xs : List Item) :
    check_e06515dc428c_20 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_e06515dc428c_20 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_e06515dc428c_20 (List.replicate 7 .yes) = .clear := by decide
example : check_e06515dc428c_20 (List.replicate 7 .unknown) = .pending := by decide
example : check_e06515dc428c_20 (List.replicate 6 .no) = .wrongCount := by decide

/- 《齐齐哈尔市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bd7235cf9
原文
第四条　农业技术推广应当遵循下列原则：
（一）有利于农业、农村经济可持续发展和增加农民收入；
（二）尊重农业劳动者和农业生产经营组织的意愿；
（三）因地制宜，经过试验、示范；
（四）公益性推广与经营性推广分类管理；
（五）兼顾经济效益、社会效益，注重生态效益；
（六）农业技术推广机构与多种农业技术推广服务方式相结合。
分项义务 · 「农业技术推广应当遵循下列原则：」
-/
def check_d819d76c342a_4 := review .obligation 6
theorem rule_d819d76c342a_4 (xs : List Item) :
    check_d819d76c342a_4 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_d819d76c342a_4 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_d819d76c342a_4 (List.replicate 6 .yes) = .clear := by decide
example : check_d819d76c342a_4 (List.replicate 6 .unknown) = .pending := by decide
example : check_d819d76c342a_4 (List.replicate 5 .no) = .wrongCount := by decide

/- 《齐齐哈尔市历史街区历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4b182b22b60
原文
第三十六条　历史建筑保护责任人应当履行下列义务：
（一）遵守保护建筑的具体保护要求；
（二）对历史建筑进行日常保养、修缮；
（三）落实历史建筑防火、防盗等安全措施；
（四）接受保护管理机关有关历史建筑保护的监督管理和业务指导。
分项义务 · 「历史建筑保护责任人应当履行下列义务：」
-/
def check_7677cf8e5ebb_36 := review .obligation 4
theorem rule_7677cf8e5ebb_36 (xs : List Item) :
    check_7677cf8e5ebb_36 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_7677cf8e5ebb_36 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_7677cf8e5ebb_36 (List.replicate 4 .yes) = .clear := by decide
example : check_7677cf8e5ebb_36 (List.replicate 4 .unknown) = .pending := by decide
example : check_7677cf8e5ebb_36 (List.replicate 3 .no) = .wrongCount := by decide

/- 《齐齐哈尔市历史街区历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4b182b22b60
原文
第四十二条　任何单位和个人不得实施下列行为：
（一）毁坏或者擅自迁移、拆除历史建筑及其构件；
（二）在历史建筑及其附属建筑设施内，安装影响历史建筑使用寿命的设备；
（三）在历史建筑及其附属建筑设施内，修建生产、储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的工厂、仓库等；
（四）在历史建筑上刻划、张贴、涂污；
（五）其他危害、损毁历史建筑或者影响历史建筑风貌的行为。
分项禁止 · 「任何单位和个人不得实施下列行为：」
-/
def check_7677cf8e5ebb_42 := review .prohibition 5
theorem rule_7677cf8e5ebb_42 (xs : List Item) :
    check_7677cf8e5ebb_42 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_7677cf8e5ebb_42 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_7677cf8e5ebb_42 (List.replicate 5 .no) = .clear := by decide
example : check_7677cf8e5ebb_42 (List.replicate 5 .unknown) = .pending := by decide
example : check_7677cf8e5ebb_42 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
原文
第二十三条　有下列情形之一的，可以修改控制性详细规划：
（一）因城市、镇总体规划修改，对控制性详细规划控制区的功能和布局产生重大影响的；
（二）因基础设施、公共服务设施和其他重大项目建设对控制性详细规划功能和布局产生重大影响的；
（三）经评估认为控制性详细规划的内容或者深度存在明显缺陷，不适应经济社会发展需要的；
（四）国家、省的有关政策发生重大变化以及法律、法规、规章规定需要修改的其他情形。
修改控制性详细规划的，组织编制机关应当对修改的必要性进行论证，征求规划地段内利害关系人的意见，并向原审批机关提出专题报告。原审批机关同意修改的，组织编制机关方可修改并依照法定程序报原审批机关审批。控制性详细规划修改涉及总体规划强制性内容的，应当先修改总体规划。
列举情形之一 · 「有下列情形之一的，可以修改控制性详细规划：」
-/
def check_50564963874a_23 := review .alternative 4
theorem rule_50564963874a_23 (xs : List Item) :
    check_50564963874a_23 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_50564963874a_23 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_50564963874a_23 (List.replicate 4 .no) = .clear := by decide
example : check_50564963874a_23 (List.replicate 4 .unknown) = .pending := by decide
example : check_50564963874a_23 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《齐齐哈尔市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a78a5b36480
原文
第二条　本市行政区域内城镇排水与污水处理及其规划，城镇排水与污水处理设施的建设、维护与保护，以及城镇内涝防治，适用本条例。
地域和事项 · 「本市行政区域内城镇排水与污水处理及其规划，城镇排水与污水处理设施的建设、维护与保护，以及城镇内涝防治，适用本条例。」
-/
def domain_e7ff7a4e0033_2 : Domain := ⟨"黑龙江省", "齐齐哈尔市", "城镇排水与污水处理及其规划，城镇排水与污水处理设施的建设、维护与保护，以及城镇内涝防治", false⟩
def check_e7ff7a4e0033_2 := route domain_e7ff7a4e0033_2
theorem rule_e7ff7a4e0033_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e7ff7a4e0033_2 p c fact other = .included ↔ territory domain_e7ff7a4e0033_2 p c ∧
    fact domain_e7ff7a4e0033_2.subject = .yes ∧ (domain_e7ff7a4e0033_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e7ff7a4e0033_2 p c fact other
example : check_e7ff7a4e0033_2 "黑龙江省" "齐齐哈尔市" (fun _ => .yes) .no = .included := by decide
example : check_e7ff7a4e0033_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e7ff7a4e0033_2 "黑龙江省" "齐齐哈尔市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《齐齐哈尔市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33524932027a
原文
第二条　本市行政区域内城镇燃气发展规划与设施建设、燃气经营与服务、燃气使用以及安全监督管理等活动，适用本条例。
地域和事项 · 「本市行政区域内城镇燃气发展规划与设施建设、燃气经营与服务、燃气使用以及安全监督管理等活动，适用本条例。」
-/
def domain_4cbf957d3e1e_2 : Domain := ⟨"黑龙江省", "齐齐哈尔市", "城镇燃气发展规划与设施建设、燃气经营与服务、燃气使用以及安全监督管理等活动", false⟩
def check_4cbf957d3e1e_2 := route domain_4cbf957d3e1e_2
theorem rule_4cbf957d3e1e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4cbf957d3e1e_2 p c fact other = .included ↔ territory domain_4cbf957d3e1e_2 p c ∧
    fact domain_4cbf957d3e1e_2.subject = .yes ∧ (domain_4cbf957d3e1e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4cbf957d3e1e_2 p c fact other
example : check_4cbf957d3e1e_2 "黑龙江省" "齐齐哈尔市" (fun _ => .yes) .no = .included := by decide
example : check_4cbf957d3e1e_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4cbf957d3e1e_2 "黑龙江省" "齐齐哈尔市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《齐齐哈尔市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183d3f7adea37c9
原文
第二条　本条例适用于本市行政区域内的城市、镇以及其他实行城市化管理的区域。
地域和事项 · 「本条例适用于本市行政区域内的城市、镇以及其他实行城市化管理的区域。」
-/
def domain_6677b34f8a8a_2 : Domain := ⟨"黑龙江省", "齐齐哈尔市", "的城市、镇以及其他实行城市化管理的区域", false⟩
def check_6677b34f8a8a_2 := route domain_6677b34f8a8a_2
theorem rule_6677b34f8a8a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6677b34f8a8a_2 p c fact other = .included ↔ territory domain_6677b34f8a8a_2 p c ∧
    fact domain_6677b34f8a8a_2.subject = .yes ∧ (domain_6677b34f8a8a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6677b34f8a8a_2 p c fact other
example : check_6677b34f8a8a_2 "黑龙江省" "齐齐哈尔市" (fun _ => .yes) .no = .included := by decide
example : check_6677b34f8a8a_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6677b34f8a8a_2 "黑龙江省" "齐齐哈尔市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《齐齐哈尔市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f60699dc8227a
原文
第二条　本市行政区域内的文明行为促进工作及其相关活动，适用本条例。
本条例所称文明行为，是指遵守宪法和法律、法规，坚持社会主义核心价值体系，符合社会主义道德规范，维护公序良俗，引领社会风尚，推动社会文明进步的行为。
地域和事项 · 「本市行政区域内的文明行为促进工作及其相关活动，适用本条例。」
-/
def domain_5234542de907_2 : Domain := ⟨"黑龙江省", "齐齐哈尔市", "的文明行为促进工作及其相关活动", false⟩
def check_5234542de907_2 := route domain_5234542de907_2
theorem rule_5234542de907_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5234542de907_2 p c fact other = .included ↔ territory domain_5234542de907_2 p c ∧
    fact domain_5234542de907_2.subject = .yes ∧ (domain_5234542de907_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5234542de907_2 p c fact other
example : check_5234542de907_2 "黑龙江省" "齐齐哈尔市" (fun _ => .yes) .no = .included := by decide
example : check_5234542de907_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5234542de907_2 "黑龙江省" "齐齐哈尔市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《齐齐哈尔市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85c3f9b81e40
原文
第二条　本市行政区域内从事档案收集、整理、保护、利用及其监督管理活动，适用本条例。
本条例所称档案，是指过去和现在的机关、团体、企业事业单位和其他组织以及个人从事经济、政治、文化、社会、生态文明、军事、外事、科技等方面活动直接形成的对国家和社会具有保存价值的各种文字、图表、声像等不同形式的历史记录。
地域和事项 · 「本市行政区域内从事档案收集、整理、保护、利用及其监督管理活动，适用本条例。」
-/
def domain_a537dee8cf8f_2 : Domain := ⟨"黑龙江省", "齐齐哈尔市", "从事档案收集、整理、保护、利用及其监督管理活动", false⟩
def check_a537dee8cf8f_2 := route domain_a537dee8cf8f_2
theorem rule_a537dee8cf8f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a537dee8cf8f_2 p c fact other = .included ↔ territory domain_a537dee8cf8f_2 p c ∧
    fact domain_a537dee8cf8f_2.subject = .yes ∧ (domain_a537dee8cf8f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a537dee8cf8f_2 p c fact other
example : check_a537dee8cf8f_2 "黑龙江省" "齐齐哈尔市" (fun _ => .yes) .no = .included := by decide
example : check_a537dee8cf8f_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a537dee8cf8f_2 "黑龙江省" "齐齐哈尔市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《齐齐哈尔市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85c3f9b81e40
原文
第六条　市、县（市、区）国家档案馆应当配备与其职责和规模相适应的专业人员，依法履行下列职责：
（一）收集本馆分管范围内的档案；
（二）按照规定整理、保管档案；
（三）向社会开放档案，并采取各种形式研究、开发档案资源，为各方面利用档案资源提供服务；
（四）开展宣传教育，发挥爱国主义教育和历史文化教育功能。
分项义务 · 「市、县（市、区）国家档案馆应当配备与其职责和规模相适应的专业人员，依法履行下列职责：」
-/
def check_a537dee8cf8f_6 := review .obligation 4
theorem rule_a537dee8cf8f_6 (xs : List Item) :
    check_a537dee8cf8f_6 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_a537dee8cf8f_6 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_a537dee8cf8f_6 (List.replicate 4 .yes) = .clear := by decide
example : check_a537dee8cf8f_6 (List.replicate 4 .unknown) = .pending := by decide
example : check_a537dee8cf8f_6 (List.replicate 3 .no) = .wrongCount := by decide

/- 《齐齐哈尔市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736f28c73502c9
原文
第二条　本市行政区域内的残疾预防与残疾人的康复、教育、劳动就业、文化生活、社会保障、无障碍环境建设等工作，适用本条例。
地域和事项 · 「本市行政区域内的残疾预防与残疾人的康复、教育、劳动就业、文化生活、社会保障、无障碍环境建设等工作，适用本条例。」
-/
def domain_c2108b97db0c_2 : Domain := ⟨"黑龙江省", "齐齐哈尔市", "的残疾预防与残疾人的康复、教育、劳动就业、文化生活、社会保障、无障碍环境建设等工作", false⟩
def check_c2108b97db0c_2 := route domain_c2108b97db0c_2
theorem rule_c2108b97db0c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c2108b97db0c_2 p c fact other = .included ↔ territory domain_c2108b97db0c_2 p c ∧
    fact domain_c2108b97db0c_2.subject = .yes ∧ (domain_c2108b97db0c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c2108b97db0c_2 p c fact other
example : check_c2108b97db0c_2 "黑龙江省" "齐齐哈尔市" (fun _ => .yes) .no = .included := by decide
example : check_c2108b97db0c_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c2108b97db0c_2 "黑龙江省" "齐齐哈尔市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《齐齐哈尔市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879308a368e
原文
第二条　本条例适用于本市行政区域内的殡葬活动及其管理。
地域和事项 · 「本条例适用于本市行政区域内的殡葬活动及其管理。」
-/
def domain_4c6156388635_2 : Domain := ⟨"黑龙江省", "齐齐哈尔市", "的殡葬活动及其管理", false⟩
def check_4c6156388635_2 := route domain_4c6156388635_2
theorem rule_4c6156388635_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4c6156388635_2 p c fact other = .included ↔ territory domain_4c6156388635_2 p c ∧
    fact domain_4c6156388635_2.subject = .yes ∧ (domain_4c6156388635_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4c6156388635_2 p c fact other
example : check_4c6156388635_2 "黑龙江省" "齐齐哈尔市" (fun _ => .yes) .no = .included := by decide
example : check_4c6156388635_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4c6156388635_2 "黑龙江省" "齐齐哈尔市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《齐齐哈尔市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879308a368e
原文
第十五条　殡仪服务机构及其工作人员，应当遵守下列规定：
（一）按照约定的时间、地点运送遗体；
（二）对殡仪专用车辆和用具，一次一消毒，保持卫生，防止疾病传染。
分项义务 · 「殡仪服务机构及其工作人员，应当遵守下列规定：」
-/
def check_4c6156388635_15 := review .obligation 2
theorem rule_4c6156388635_15 (xs : List Item) :
    check_4c6156388635_15 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_4c6156388635_15 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_4c6156388635_15 (List.replicate 2 .yes) = .clear := by decide
example : check_4c6156388635_15 (List.replicate 2 .unknown) = .pending := by decide
example : check_4c6156388635_15 (List.replicate 1 .no) = .wrongCount := by decide

/- 《齐齐哈尔市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4a7b1382bf2
原文
第三条　本条例适用于本市行政区域内水资源的管理。
地域和事项 · 「本条例适用于本市行政区域内水资源的管理。」
-/
def domain_a63113e4cea6_3 : Domain := ⟨"黑龙江省", "齐齐哈尔市", "水资源的管理", false⟩
def check_a63113e4cea6_3 := route domain_a63113e4cea6_3
theorem rule_a63113e4cea6_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a63113e4cea6_3 p c fact other = .included ↔ territory domain_a63113e4cea6_3 p c ∧
    fact domain_a63113e4cea6_3.subject = .yes ∧ (domain_a63113e4cea6_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_a63113e4cea6_3 p c fact other
example : check_a63113e4cea6_3 "黑龙江省" "齐齐哈尔市" (fun _ => .yes) .no = .included := by decide
example : check_a63113e4cea6_3 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a63113e4cea6_3 "黑龙江省" "齐齐哈尔市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《齐齐哈尔市限制养犬规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a14d05b08
原文
第十二条　经批准养犬的，必须遵守下列规定：
（一）不得携犬进出市场、商店、饭店、公园、公共绿地、学校、医院、展览馆、文化娱乐场所、体育场馆、游泳场、车站、码头、机场以及其他公共场所；
（二）不得携犬乘坐公共交通工具；
（三）小型观赏犬出户时，必须挂犬牌、束犬链，由成年人牵领，其它犬应当实行拴养或者圈养，不得出户；
小型观赏犬出户时间为每日18时至次日6时；
（四）犬在户外排泄粪便的，携犬人应立即予以清除；
（五）不得侵扰他人的正常生活；
（六）定期为犬注射预防狂犬病疫苗。
分项义务 · 「经批准养犬的，必须遵守下列规定：」
-/
def check_4db21f02bdcc_12 := review .obligation 6
theorem rule_4db21f02bdcc_12 (xs : List Item) :
    check_4db21f02bdcc_12 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_4db21f02bdcc_12 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_4db21f02bdcc_12 (List.replicate 6 .yes) = .clear := by decide
example : check_4db21f02bdcc_12 (List.replicate 6 .unknown) = .pending := by decide
example : check_4db21f02bdcc_12 (List.replicate 5 .no) = .wrongCount := by decide

end LocalLaw.Supplement
