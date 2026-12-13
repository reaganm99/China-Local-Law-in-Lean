import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《淮安国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b736b4f6d0c55
原文节选
第十二条（节选）　在淮安国家历史文化名城保护范围内禁止进行下列活动：（一）破坏传统格局和历史风貌；（二）占用保护规划确定保留的园林绿地、河湖水系、道路等；
按引导语核对前两项禁止事项
-/
def check_97295f9ae7d5_12 : Rule :=
  ⟨"在淮安国家历史文化名城保护范围内禁止进行下列活动", .ban, "破坏传统格局和历史风貌", "占用保护规划确定保留的园林绿地、河湖水系、道路等"⟩
theorem rule_97295f9ae7d5_12 (e : Evidence) (i : Position) :
    review check_97295f9ae7d5_12 e i = .prohibited ↔
    e.applies check_97295f9ae7d5_12 i (words check_97295f9ae7d5_12 i) = .yes ∧
    e.fact check_97295f9ae7d5_12 i (words check_97295f9ae7d5_12 i) = .yes :=
  positive_iff check_97295f9ae7d5_12 e i
example : tests check_97295f9ae7d5_12 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文节选
第六十七条（节选）　住宅物业管理区域内，禁止下列行为：（一）擅自改变物业的规划用途；（二）损坏或者擅自变动房屋承重结构、主体结构，存放超负重物品；
按引导语核对前两项禁止事项
-/
def check_103ab5ba880e_67 : Rule :=
  ⟨"住宅物业管理区域内，禁止下列行为", .ban, "擅自改变物业的规划用途", "损坏或者擅自变动房屋承重结构、主体结构，存放超负重物品"⟩
theorem rule_103ab5ba880e_67 (e : Evidence) (i : Position) :
    review check_103ab5ba880e_67 e i = .prohibited ↔
    e.applies check_103ab5ba880e_67 i (words check_103ab5ba880e_67 i) = .yes ∧
    e.fact check_103ab5ba880e_67 i (words check_103ab5ba880e_67 i) = .yes :=
  positive_iff check_103ab5ba880e_67 e i
example : tests check_103ab5ba880e_67 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文节选
第八十七条（节选）　违反本条例第六十七条规定，由市、县（区）相关主管部门按照各自职责和相关规定查处：（一）违反第二项、第四项、第十项规定的，由住房和城乡建设主管部门依法查处；（二）违反第三项、第八项、第十二项至第十四项规定的，由城市管理主管部门依法查处；
按引导语核对前两项的归属
-/
def check_103ab5ba880e_87 : Rule :=
  ⟨"违反本条例第六十七条规定，由市、县（区）相关主管部门按照各自职责和相关规定查处", .member, "违反第二项、第四项、第十项规定的，由住房和城乡建设主管部门依法查处", "违反第三项、第八项、第十二项至第十四项规定的，由城市管理主管部门依法查处"⟩
theorem rule_103ab5ba880e_87 (e : Evidence) (i : Position) :
    review check_103ab5ba880e_87 e i = .listed ↔
    e.applies check_103ab5ba880e_87 i (words check_103ab5ba880e_87 i) = .yes ∧
    e.fact check_103ab5ba880e_87 i (words check_103ab5ba880e_87 i) = .yes :=
  positive_iff check_103ab5ba880e_87 e i
example : tests check_103ab5ba880e_87 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《淮安市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc62322173fa4
原文节选
第十三条（节选）　根据规划独立或者配套建设的公共停车场应当符合下列规定的条件：（一）按照规范设置停车场标志牌；（二）使用混凝土、沥青、砂石或者植草砖等进行地面硬化处理，并保持坚实、平整；
按引导语核对前两项的归属
-/
def check_abb0fd635a27_13 : Rule :=
  ⟨"根据规划独立或者配套建设的公共停车场应当符合下列规定的条件", .member, "按照规范设置停车场标志牌", "使用混凝土、沥青、砂石或者植草砖等进行地面硬化处理，并保持坚实、平整"⟩
theorem rule_abb0fd635a27_13 (e : Evidence) (i : Position) :
    review check_abb0fd635a27_13 e i = .listed ↔
    e.applies check_abb0fd635a27_13 i (words check_abb0fd635a27_13 i) = .yes ∧
    e.fact check_abb0fd635a27_13 i (words check_abb0fd635a27_13 i) = .yes :=
  positive_iff check_abb0fd635a27_13 e i
example : tests check_abb0fd635a27_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《淮安市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc62322173fa4
原文节选
第十五条（节选）　下列区域或者路段不得施划道路停车泊位：（一）消防车通道、盲道、无障碍坡道以及检查井上方区域；（二）双向通行的宽度小于八米、单向通行的宽度小于六米的机动车车行道；
按引导语核对前两项禁止事项
-/
def check_abb0fd635a27_15 : Rule :=
  ⟨"下列区域或者路段不得施划道路停车泊位", .ban, "消防车通道、盲道、无障碍坡道以及检查井上方区域", "双向通行的宽度小于八米、单向通行的宽度小于六米的机动车车行道"⟩
theorem rule_abb0fd635a27_15 (e : Evidence) (i : Position) :
    review check_abb0fd635a27_15 e i = .prohibited ↔
    e.applies check_abb0fd635a27_15 i (words check_abb0fd635a27_15 i) = .yes ∧
    e.fact check_abb0fd635a27_15 i (words check_abb0fd635a27_15 i) = .yes :=
  positive_iff check_abb0fd635a27_15 e i
example : tests check_abb0fd635a27_15 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《淮安市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d0181939ecc0e1fe2
原文节选
第十六条（节选）　市场开办者应当依法建立健全并落实农贸市场内食品安全、安全生产、环境卫生、经营秩序等管理制度，履行下列义务：（一）建立场内经营者档案，及时更新场内经营者信息。场内经营者信息包括名称或者姓名、社会信用代码或者身份证号码、联系方式、住所，经营的食用农产品主要品种、产地、进货渠道，以及管理中发现的问题和处理情况等。（二）查验场内经营者所经营的食用农产品产地证明或者购货凭证、合格证明文件；场内经营者无法提供的，市场开办者应当抽样检验或者快速检测；抽样检验或者快速检测合格的，方可进入市场销售。
按引导语核对前两项义务
-/
def check_be9b66173cfc_16 : Rule :=
  ⟨"市场开办者应当依法建立健全并落实农贸市场内食品安全、安全生产、环境卫生、经营秩序等管理制度，履行下列义务", .must, "建立场内经营者档案，及时更新场内经营者信息。场内经营者信息包括名称或者姓名、社会信用代码或者身份证号码、联系方式、住所，经营的食用农产品主要品种、产地、进货渠道，以及管理中发现的问题和处理情况等", "查验场内经营者所经营的食用农产品产地证明或者购货凭证、合格证明文件；场内经营者无法提供的，市场开办者应当抽样检验或者快速检测；抽样检验或者快速检测合格的，方可进入市场销售"⟩
theorem rule_be9b66173cfc_16 (e : Evidence) (i : Position) :
    review check_be9b66173cfc_16 e i = .fulfilled ↔
    e.applies check_be9b66173cfc_16 i (words check_be9b66173cfc_16 i) = .yes ∧
    e.fact check_be9b66173cfc_16 i (words check_be9b66173cfc_16 i) = .yes :=
  positive_iff check_be9b66173cfc_16 e i
example : tests check_be9b66173cfc_16 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《淮安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08438d2d3230a
原文节选
第十六条（节选）　公民应当自觉遵守下列公共环境行为规范：（一）不随地吐痰，不乱扔垃圾，不随地大小便，不攀折花草树木，不损毁绿地草坪；（二）不在禁烟场所吸烟，不在控制吸烟场所除指定地点以外的地点吸烟，有未成年人、孕妇在场时不吸烟；
按引导语核对前两项义务
-/
def check_da58e444018b_16 : Rule :=
  ⟨"公民应当自觉遵守下列公共环境行为规范", .must, "不随地吐痰，不乱扔垃圾，不随地大小便，不攀折花草树木，不损毁绿地草坪", "不在禁烟场所吸烟，不在控制吸烟场所除指定地点以外的地点吸烟，有未成年人、孕妇在场时不吸烟"⟩
theorem rule_da58e444018b_16 (e : Evidence) (i : Position) :
    review check_da58e444018b_16 e i = .fulfilled ↔
    e.applies check_da58e444018b_16 i (words check_da58e444018b_16 i) = .yes ∧
    e.fact check_da58e444018b_16 i (words check_da58e444018b_16 i) = .yes :=
  positive_iff check_da58e444018b_16 e i
example : tests check_da58e444018b_16 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《淮安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08438d2d3230a
原文节选
第二十二条（节选）　重点治理下列不文明行为：（一）在广场、办公区、学校、居民生活集中区、商业街区等场所使用音响器材和作业设备产生超过规定标准的噪声，干扰他人工作、学习、生活的；（二）在学校、图书馆、纪念馆、博物馆、影剧院、医院、商场、餐馆、候机（车）楼站等公共场所内大声喧哗、粗言秽语、争吵争斗的；
按引导语核对前两项的归属
-/
def check_da58e444018b_22 : Rule :=
  ⟨"重点治理下列不文明行为", .member, "在广场、办公区、学校、居民生活集中区、商业街区等场所使用音响器材和作业设备产生超过规定标准的噪声，干扰他人工作、学习、生活的", "在学校、图书馆、纪念馆、博物馆、影剧院、医院、商场、餐馆、候机（车）楼站等公共场所内大声喧哗、粗言秽语、争吵争斗的"⟩
theorem rule_da58e444018b_22 (e : Evidence) (i : Position) :
    review check_da58e444018b_22 e i = .listed ↔
    e.applies check_da58e444018b_22 i (words check_da58e444018b_22 i) = .yes ∧
    e.fact check_da58e444018b_22 i (words check_da58e444018b_22 i) = .yes :=
  positive_iff check_da58e444018b_22 e i
example : tests check_da58e444018b_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《淮安市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282caa006fcc
原文节选
第二十条（节选）　在文物保护单位的保护范围内，不得实施下列行为：（一）擅自修建建筑物、构筑物或者设置户外广告设施；（二）擅自修建人造景点、种植大型乔木；
按引导语核对前两项禁止事项
-/
def check_0cf3cf18efbb_20 : Rule :=
  ⟨"在文物保护单位的保护范围内，不得实施下列行为", .ban, "擅自修建建筑物、构筑物或者设置户外广告设施", "擅自修建人造景点、种植大型乔木"⟩
theorem rule_0cf3cf18efbb_20 (e : Evidence) (i : Position) :
    review check_0cf3cf18efbb_20 e i = .prohibited ↔
    e.applies check_0cf3cf18efbb_20 i (words check_0cf3cf18efbb_20 i) = .yes ∧
    e.fact check_0cf3cf18efbb_20 i (words check_0cf3cf18efbb_20 i) = .yes :=
  positive_iff check_0cf3cf18efbb_20 e i
example : tests check_0cf3cf18efbb_20 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

end LocalLaw.Supplement
