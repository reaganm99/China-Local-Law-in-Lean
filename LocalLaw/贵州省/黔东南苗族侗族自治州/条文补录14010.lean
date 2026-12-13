import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第二十三条（节选）　㵲阳河河道管理的范围包括：（一）有堤防或者护岸的，以堤防外坡脚线、护岸控导工程外沿线确定，包括两岸堤防或者护岸之间的水域、整治工程、沙洲、滩地（含可耕地）、行洪区等；（二）无堤防的，有防洪规划的按照设计洪水位确定，无防洪规划的按照国家防洪标准规定确定；（三）水库库区河段，已征地的按照水库征地退赔线确定，未征地的按照水库校核洪水位确定。
列举事项的分项归属
-/
def check_5a1b3fc336a1_23 : Rule :=
  ⟨"㵲阳河河道管理的范围包括：", .candidate, ["有堤防或者护岸的，以堤防外坡脚线、护岸控导工程外沿线确定，包括两岸堤防或者护岸之间的水域、整治工程、沙洲、滩地（含可耕地）、行洪区等", "无堤防的，有防洪规划的按照设计洪水位确定，无防洪规划的按照国家防洪标准规定确定", "水库库区河段，已征地的按照水库征地退赔线确定，未征地的按照水库校核洪水位确定"]⟩
theorem rule_5a1b3fc336a1_23 (e : Evidence) :
    confirmed check_5a1b3fc336a1_23 e = true ↔ e.sameCase = true ∧ e.common check_5a1b3fc336a1_23.head = .yes ∧
      (∃ s ∈ check_5a1b3fc336a1_23.items, matched check_5a1b3fc336a1_23 e s = true) ∧
      (requiresAll check_5a1b3fc336a1_23.mode = true → ∀ s ∈ check_5a1b3fc336a1_23.items, accounted check_5a1b3fc336a1_23 e s = true) :=
  confirmed_iff check_5a1b3fc336a1_23 e
set_option maxRecDepth 4096 in
example : tests check_5a1b3fc336a1_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第四十条（节选）　禁止在㵲阳河流域发展下列产业：（一）不符合国家产业政策的；（二）不符合生态环境保护要求的；（三）不符合㵲阳河流域保护综合规划、区域保护专项规划的。
列举禁令的行为命中
-/
def check_5a1b3fc336a1_40 : Rule :=
  ⟨"禁止在㵲阳河流域发展下列产业：", .prohibited, ["不符合国家产业政策的", "不符合生态环境保护要求的", "不符合㵲阳河流域保护综合规划、区域保护专项规划的"]⟩
theorem rule_5a1b3fc336a1_40 (e : Evidence) :
    confirmed check_5a1b3fc336a1_40 e = true ↔ e.sameCase = true ∧ e.common check_5a1b3fc336a1_40.head = .yes ∧
      (∃ s ∈ check_5a1b3fc336a1_40.items, matched check_5a1b3fc336a1_40 e s = true) ∧
      (requiresAll check_5a1b3fc336a1_40.mode = true → ∀ s ∈ check_5a1b3fc336a1_40.items, accounted check_5a1b3fc336a1_40 e s = true) :=
  confirmed_iff check_5a1b3fc336a1_40 e
set_option maxRecDepth 4096 in
example : tests check_5a1b3fc336a1_40 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黔东南苗族侗族自治州月亮山梯田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d90b6325cd
原文节选
第二十五条（节选）　梯田保护区范围内，禁止下列行为：（一）擅自改变梯田的农业用途；（二）擅自以小田改大田等方式破坏梯田形态；（三）弃耕抛荒；（四）占用耕地建窑、建坟或者擅自在耕地上建房、挖砂、采石、采矿、取土等；（五）侵占、损毁梯田灌溉设施；（六）建设生活垃圾填埋场和工业废物集中贮存、处置的设施、场所；（七）擅自倾倒、堆放、丢弃、抛撒、遗撒固体废物；（八）擅自截流或者改变河流、溪流的自然状态；（九）法律、法规禁止的其他行为。
列举禁令的行为命中
-/
def check_97375c274624_25 : Rule :=
  ⟨"梯田保护区范围内，禁止下列行为：", .prohibited, ["擅自改变梯田的农业用途", "擅自以小田改大田等方式破坏梯田形态", "弃耕抛荒", "占用耕地建窑、建坟或者擅自在耕地上建房、挖砂、采石、采矿、取土等", "侵占、损毁梯田灌溉设施", "建设生活垃圾填埋场和工业废物集中贮存、处置的设施、场所", "擅自倾倒、堆放、丢弃、抛撒、遗撒固体废物", "擅自截流或者改变河流、溪流的自然状态", "法律、法规禁止的其他行为"]⟩
theorem rule_97375c274624_25 (e : Evidence) :
    confirmed check_97375c274624_25 e = true ↔ e.sameCase = true ∧ e.common check_97375c274624_25.head = .yes ∧
      (∃ s ∈ check_97375c274624_25.items, matched check_97375c274624_25 e s = true) ∧
      (requiresAll check_97375c274624_25.mode = true → ∀ s ∈ check_97375c274624_25.items, accounted check_97375c274624_25 e s = true) :=
  confirmed_iff check_97375c274624_25 e
set_option maxRecDepth 4096 in
example : tests check_97375c274624_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黔东南苗族侗族自治州隆里古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069d9e5c334ae
原文节选
第五条（节选）　隆里乡人民政府负责隆里古城保护管理的具体工作，履行下列职责：（一）组织实施古城保护有关法律、法规；（二）编制隆里古城保护名录、建立档案、设置保护标识、明确保护责任单位；（三）负责隆里古城基础设施和公共服务设施建设、房屋修缮改造等活动的监督管理；（四）与隆里古城保护管理有关的其他工作。
职责清单中适用项目的记录
-/
def check_7f70057ee054_5 : Rule :=
  ⟨"隆里乡人民政府负责隆里古城保护管理的具体工作，履行下列职责：", .role, ["组织实施古城保护有关法律、法规", "编制隆里古城保护名录、建立档案、设置保护标识、明确保护责任单位", "负责隆里古城基础设施和公共服务设施建设、房屋修缮改造等活动的监督管理", "与隆里古城保护管理有关的其他工作"]⟩
theorem rule_7f70057ee054_5 (e : Evidence) :
    confirmed check_7f70057ee054_5 e = true ↔ e.sameCase = true ∧ e.common check_7f70057ee054_5.head = .yes ∧
      (∃ s ∈ check_7f70057ee054_5.items, matched check_7f70057ee054_5 e s = true) ∧
      (requiresAll check_7f70057ee054_5.mode = true → ∀ s ∈ check_7f70057ee054_5.items, accounted check_7f70057ee054_5 e s = true) :=
  confirmed_iff check_7f70057ee054_5 e
set_option maxRecDepth 4096 in
example : tests check_7f70057ee054_5 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《黔东南苗族侗族自治州隆里古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069d9e5c334ae
原文节选
第九条（节选）　隆里古城保护对象包括：（一）龙标书院、古塔、寺庙、祠堂、古水井、状元桥、平水石桥、古墓、古碑、石牌坊等文物古迹；（二）陶家大院、科甲第、书香第、济阳第、三槐第等传统民居；（三）隆里千户所衙署、状元祠等历史建筑；（四）城墙、城门、城河、城壕、网格水系、三街六巷、“丁”字形街道、花街路面等古城格局；（五）所丁街、泉远井等红色文化资源；（六）五马山、归凤山、文笔山、禹门峰、凌云山、长庚山、洪钟山、真武山、龙溪河等自然景观；（七）花脸龙、玩龙灯、唱汉戏、迎故事等民俗文化；（八）酱粑、印合粑、炒米等地方特色食品制作技艺；（九）其他具有保护价值的对象。
列举事项的分项归属
-/
def check_7f70057ee054_9 : Rule :=
  ⟨"隆里古城保护对象包括：", .candidate, ["龙标书院、古塔、寺庙、祠堂、古水井、状元桥、平水石桥、古墓、古碑、石牌坊等文物古迹", "陶家大院、科甲第、书香第、济阳第、三槐第等传统民居", "隆里千户所衙署、状元祠等历史建筑", "城墙、城门、城河、城壕、网格水系、三街六巷、“丁”字形街道、花街路面等古城格局", "所丁街、泉远井等红色文化资源", "五马山、归凤山、文笔山、禹门峰、凌云山、长庚山、洪钟山、真武山、龙溪河等自然景观", "花脸龙、玩龙灯、唱汉戏、迎故事等民俗文化", "酱粑、印合粑、炒米等地方特色食品制作技艺", "其他具有保护价值的对象"]⟩
theorem rule_7f70057ee054_9 (e : Evidence) :
    confirmed check_7f70057ee054_9 e = true ↔ e.sameCase = true ∧ e.common check_7f70057ee054_9.head = .yes ∧
      (∃ s ∈ check_7f70057ee054_9.items, matched check_7f70057ee054_9 e s = true) ∧
      (requiresAll check_7f70057ee054_9.mode = true → ∀ s ∈ check_7f70057ee054_9.items, accounted check_7f70057ee054_9 e s = true) :=
  confirmed_iff check_7f70057ee054_9 e
set_option maxRecDepth 4096 in
example : tests check_7f70057ee054_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黔东南苗族侗族自治州隆里古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069d9e5c334ae
原文节选
第十一条（节选）　隆里古城核心保护区内应当遵守下列规定：（一）保持和延续“丁”字型通廊和“三街六巷九院子”的历史格局、空间尺度、特色铺装和历史要素的完整性，保持传统建筑原有高度、体量、外形及色彩等建筑风貌；（二）除必要的基础设施和公共服务设施外，不得进行新建、扩建活动；新建、扩建基础设施和公共服务设施，应当符合保护规划，并与传统格局和风貌相协调；（三）传统徽式建筑的维护修缮应当保持“青瓦面、坡屋顶、马头墙、八字门、木格窗”样式，色彩以徽派的灰、白为主；传统木结构房屋可以按照“里砖外木”的要求维护修缮，建筑色彩以传统的棕褐色为主；（四）古路桥涵垣、古井古塘等建（构）筑物的维护修缮，应当遵循修旧如旧的原则。
逐项要求的履行记录
-/
def check_7f70057ee054_11 : Rule :=
  ⟨"隆里古城核心保护区内应当遵守下列规定：", .duty, ["保持和延续“丁”字型通廊和“三街六巷九院子”的历史格局、空间尺度、特色铺装和历史要素的完整性，保持传统建筑原有高度、体量、外形及色彩等建筑风貌", "除必要的基础设施和公共服务设施外，不得进行新建、扩建活动；新建、扩建基础设施和公共服务设施，应当符合保护规划，并与传统格局和风貌相协调", "传统徽式建筑的维护修缮应当保持“青瓦面、坡屋顶、马头墙、八字门、木格窗”样式，色彩以徽派的灰、白为主；传统木结构房屋可以按照“里砖外木”的要求维护修缮，建筑色彩以传统的棕褐色为主", "古路桥涵垣、古井古塘等建（构）筑物的维护修缮，应当遵循修旧如旧的原则"]⟩
theorem rule_7f70057ee054_11 (e : Evidence) :
    confirmed check_7f70057ee054_11 e = true ↔ e.sameCase = true ∧ e.common check_7f70057ee054_11.head = .yes ∧
      (∃ s ∈ check_7f70057ee054_11.items, matched check_7f70057ee054_11 e s = true) ∧
      (requiresAll check_7f70057ee054_11.mode = true → ∀ s ∈ check_7f70057ee054_11.items, accounted check_7f70057ee054_11 e s = true) :=
  confirmed_iff check_7f70057ee054_11 e
set_option maxRecDepth 4096 in
example : tests check_7f70057ee054_11 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《黔东南苗族侗族自治州隆里古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069d9e5c334ae
原文节选
第二十七条（节选）　鼓励、支持单位和个人在隆里古城内依法从事下列活动：（一）开展古城游、文化游、乡村游等特色旅游；（二）开办历史文化传承、生态环境保护、农耕文化体验等研学、培训机构；（三）制作、销售、展示传统手工艺品、民俗工艺品和纪念品；（四）经营特色美食、民宿、茶室、酒吧及健康养生等行业；（五）组织舞龙等民俗民间文艺表演；（六）其他有利于古城保护和历史文化传承、传播的活动。
列举事项的分项归属
-/
def check_7f70057ee054_27 : Rule :=
  ⟨"鼓励、支持单位和个人在隆里古城内依法从事下列活动：", .candidate, ["开展古城游、文化游、乡村游等特色旅游", "开办历史文化传承、生态环境保护、农耕文化体验等研学、培训机构", "制作、销售、展示传统手工艺品、民俗工艺品和纪念品", "经营特色美食、民宿、茶室、酒吧及健康养生等行业", "组织舞龙等民俗民间文艺表演", "其他有利于古城保护和历史文化传承、传播的活动"]⟩
theorem rule_7f70057ee054_27 (e : Evidence) :
    confirmed check_7f70057ee054_27 e = true ↔ e.sameCase = true ∧ e.common check_7f70057ee054_27.head = .yes ∧
      (∃ s ∈ check_7f70057ee054_27.items, matched check_7f70057ee054_27 e s = true) ∧
      (requiresAll check_7f70057ee054_27.mode = true → ∀ s ∈ check_7f70057ee054_27.items, accounted check_7f70057ee054_27 e s = true) :=
  confirmed_iff check_7f70057ee054_27 e
set_option maxRecDepth 4096 in
example : tests check_7f70057ee054_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
