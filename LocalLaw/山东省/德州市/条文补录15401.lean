import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《德州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742dc86ccd786f
原文节选
第二十四条（节选）　下列场所和区域，禁止携带犬只进入：（一）机关、团体、企事业单位的办公场所；（二）学校、幼儿园及其他少年儿童活动场所；（三）养老机构、医疗机构；（四）金融、通讯、商场、宾馆、餐饮场所、室内农贸市场等经营场所；（五）体育场馆、博物馆、图书馆、影剧院、网吧等公共文化娱乐场所；（六）候车室和除小型出租汽车以外的公共交通工具，携犬乘坐小型出租汽车应当征得驾驶人同意；（七）设有犬只禁入标识的城市公园、广场等场所。
连续编号分项核对·列举禁令的行为命中
-/
def check_8d0b85326c95_24 : Rule :=
  ⟨"下列场所和区域，禁止携带犬只进入：", .prohibited, ["机关、团体、企事业单位的办公场所", "学校、幼儿园及其他少年儿童活动场所", "养老机构、医疗机构", "金融、通讯、商场、宾馆、餐饮场所、室内农贸市场等经营场所", "体育场馆、博物馆、图书馆、影剧院、网吧等公共文化娱乐场所", "候车室和除小型出租汽车以外的公共交通工具，携犬乘坐小型出租汽车应当征得驾驶人同意", "设有犬只禁入标识的城市公园、广场等场所"]⟩
theorem rule_8d0b85326c95_24 (e : Evidence) :
    confirmed check_8d0b85326c95_24 e = true ↔ e.sameCase = true ∧ e.common check_8d0b85326c95_24.head = .yes ∧
      (∃ s ∈ check_8d0b85326c95_24.items, matched check_8d0b85326c95_24 e s = true) ∧
      (requiresAll check_8d0b85326c95_24.mode = true → ∀ s ∈ check_8d0b85326c95_24.items, accounted check_8d0b85326c95_24 e s = true) :=
  confirmed_iff check_8d0b85326c95_24 e
set_option maxRecDepth 4096 in
example : tests check_8d0b85326c95_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《德州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186351334732052
原文节选
第十六条（节选）　城市绿地养护管理责任按照下列规定分工负责：（一）政府投资建设的公园绿地、广场用地、道路附属绿地等公共绿化，由政府确定的养护管理单位负责；（二）单位附属绿地及其管界内的防护绿地，由该单位负责；（三）居住区绿地，实行物业管理的，按照约定，由物业服务人负责；未实行物业管理的，由产权人或者管理单位负责；（四）建设工程范围内保留的绿地，在建设期间由建设单位负责；（五）公路、铁路、河道、湖泊、水库等用地范围内的绿地由相关管理部门或者责任单位负责；（六）闲置土地和三个月内未开工的建设项目用地的临时绿化，由土地使用权人、管理人或者建设单位负责。
连续编号分项核对·列举事项的分项归属
-/
def check_fc2b1d646032_16 : Rule :=
  ⟨"城市绿地养护管理责任按照下列规定分工负责：", .candidate, ["政府投资建设的公园绿地、广场用地、道路附属绿地等公共绿化，由政府确定的养护管理单位负责", "单位附属绿地及其管界内的防护绿地，由该单位负责", "居住区绿地，实行物业管理的，按照约定，由物业服务人负责；未实行物业管理的，由产权人或者管理单位负责", "建设工程范围内保留的绿地，在建设期间由建设单位负责", "公路、铁路、河道、湖泊、水库等用地范围内的绿地由相关管理部门或者责任单位负责", "闲置土地和三个月内未开工的建设项目用地的临时绿化，由土地使用权人、管理人或者建设单位负责"]⟩
theorem rule_fc2b1d646032_16 (e : Evidence) :
    confirmed check_fc2b1d646032_16 e = true ↔ e.sameCase = true ∧ e.common check_fc2b1d646032_16.head = .yes ∧
      (∃ s ∈ check_fc2b1d646032_16.items, matched check_fc2b1d646032_16 e s = true) ∧
      (requiresAll check_fc2b1d646032_16.mode = true → ∀ s ∈ check_fc2b1d646032_16.items, accounted check_fc2b1d646032_16 e s = true) :=
  confirmed_iff check_fc2b1d646032_16 e
set_option maxRecDepth 4096 in
example : tests check_fc2b1d646032_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《德州市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a21d1458ba
原文节选
第二十五条（节选）　市、大运河沿线县（区）文化和旅游主管部门应当会同有关部门，按照适度、合理、可持续的要求，采取下列措施促进大运河文化遗产传承利用：（一）加强对传承人和后继人才培养，提供必要的传承、展示平台，支持相关产品宣传和销售；（二）结合传统节庆以及传统民俗活动，组织开展非物质文化遗产主题展示或者体验活动；（三）开展大运河文化主题文学、书法、美术等文艺创作和展演展播活动；推动传统戏剧、舞蹈、技艺等大运河非物质文化遗产进农村、进社区、进校园、进企业；（四）培育和发展大运河文化创意设计服务、文化投资运营、文化娱乐休闲服务等文化产业；（五）其他有利于大运河文化遗产保护传承利用的措施。
连续编号分项核对·列举事项的分项归属
-/
def check_c277aa3a10cc_25 : Rule :=
  ⟨"市、大运河沿线县（区）文化和旅游主管部门应当会同有关部门，按照适度、合理、可持续的要求，采取下列措施促进大运河文化遗产传承利用：", .candidate, ["加强对传承人和后继人才培养，提供必要的传承、展示平台，支持相关产品宣传和销售", "结合传统节庆以及传统民俗活动，组织开展非物质文化遗产主题展示或者体验活动", "开展大运河文化主题文学、书法、美术等文艺创作和展演展播活动；推动传统戏剧、舞蹈、技艺等大运河非物质文化遗产进农村、进社区、进校园、进企业", "培育和发展大运河文化创意设计服务、文化投资运营、文化娱乐休闲服务等文化产业", "其他有利于大运河文化遗产保护传承利用的措施"]⟩
theorem rule_c277aa3a10cc_25 (e : Evidence) :
    confirmed check_c277aa3a10cc_25 e = true ↔ e.sameCase = true ∧ e.common check_c277aa3a10cc_25.head = .yes ∧
      (∃ s ∈ check_c277aa3a10cc_25.items, matched check_c277aa3a10cc_25 e s = true) ∧
      (requiresAll check_c277aa3a10cc_25.mode = true → ∀ s ∈ check_c277aa3a10cc_25.items, accounted check_c277aa3a10cc_25 e s = true) :=
  confirmed_iff check_c277aa3a10cc_25 e
set_option maxRecDepth 4096 in
example : tests check_c277aa3a10cc_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《德州市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686003a03612ff
原文节选
第四条（节选）　本市行政区域内，下列文物受国家保护:（一）具有历史、艺术、科学价值的古文化遗址、古墓葬、古建筑、石刻、壁画；（二）与重大历史事件、革命运动或者著名人物有关的以及具有重要纪念意义、教育意义或者史料价值的近现代重要史迹、实物、代表性建筑；（三）历史上各时代珍贵的艺术品、工艺美术品；（四）历史上各时代重要的文献资料以及具有历史、艺术、科学价值的手稿和图书资料等；（五）反映历史上各时代、各民族社会制度、社会生产、社会生活的代表性实物；（六）法律、法规规定的其他文物。
连续编号分项核对·列举事项的分项归属
-/
def check_493a620375db_4 : Rule :=
  ⟨"本市行政区域内，下列文物受国家保护:", .candidate, ["具有历史、艺术、科学价值的古文化遗址、古墓葬、古建筑、石刻、壁画", "与重大历史事件、革命运动或者著名人物有关的以及具有重要纪念意义、教育意义或者史料价值的近现代重要史迹、实物、代表性建筑", "历史上各时代珍贵的艺术品、工艺美术品", "历史上各时代重要的文献资料以及具有历史、艺术、科学价值的手稿和图书资料等", "反映历史上各时代、各民族社会制度、社会生产、社会生活的代表性实物", "法律、法规规定的其他文物"]⟩
theorem rule_493a620375db_4 (e : Evidence) :
    confirmed check_493a620375db_4 e = true ↔ e.sameCase = true ∧ e.common check_493a620375db_4.head = .yes ∧
      (∃ s ∈ check_493a620375db_4.items, matched check_493a620375db_4 e s = true) ∧
      (requiresAll check_493a620375db_4.mode = true → ∀ s ∈ check_493a620375db_4.items, accounted check_493a620375db_4 e s = true) :=
  confirmed_iff check_493a620375db_4 e
set_option maxRecDepth 4096 in
example : tests check_493a620375db_4 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《德州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02423e3be6aa4
原文节选
第十三条（节选）　生活垃圾应当按照下列规定分类处理与资源化利用：（一）可回收物由资源化利用企业进行回收利用；（二）有害垃圾按照国家、省有关规定进行无害化处理；属于危险废物的，按照危险废物处理；（三）厨余垃圾采取生化处理技术或者高压脱水后焚烧等方式进行资源化利用或者无害化处理；（四）其他垃圾采用焚烧发电、卫生填埋等方式进行无害化处理。
连续编号分项核对·列举事项的分项归属
-/
def check_5258097beab7_13 : Rule :=
  ⟨"生活垃圾应当按照下列规定分类处理与资源化利用：", .candidate, ["可回收物由资源化利用企业进行回收利用", "有害垃圾按照国家、省有关规定进行无害化处理；属于危险废物的，按照危险废物处理", "厨余垃圾采取生化处理技术或者高压脱水后焚烧等方式进行资源化利用或者无害化处理", "其他垃圾采用焚烧发电、卫生填埋等方式进行无害化处理"]⟩
theorem rule_5258097beab7_13 (e : Evidence) :
    confirmed check_5258097beab7_13 e = true ↔ e.sameCase = true ∧ e.common check_5258097beab7_13.head = .yes ∧
      (∃ s ∈ check_5258097beab7_13.items, matched check_5258097beab7_13 e s = true) ∧
      (requiresAll check_5258097beab7_13.mode = true → ∀ s ∈ check_5258097beab7_13.items, accounted check_5258097beab7_13 e s = true) :=
  confirmed_iff check_5258097beab7_13 e
set_option maxRecDepth 4096 in
example : tests check_5258097beab7_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
