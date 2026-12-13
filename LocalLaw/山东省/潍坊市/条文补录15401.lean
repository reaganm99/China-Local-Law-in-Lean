import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《潍坊市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c2660d293c24
原文节选
第三十七条（节选）　在符合结构、消防等专业管理要求和有关保护规划要求的前提下，保护责任人按照本条例第三十四条第一项的规定对历史建筑、传统风貌建筑进行多种功能使用时，按照下列规定执行：（一）历史建筑、传统风貌建筑的实际使用用途与权属登记中房屋用途不一致的，应当经市、县（市、区）人民政府自然资源和规划主管部门会同同级文物主管部门批准，并依照有关法律、法规的规定办理相关手续；（二）不增加历史建筑、传统风貌建筑建筑面积、建筑高度、不扩大其基底面积、不改变其四至关系、不改变外立面或者结构的，无需报请自然资源和规划部门批准。
连续编号分项核对·列举事项的分项归属
-/
def check_25ca18dd5896_37 : Rule :=
  ⟨"在符合结构、消防等专业管理要求和有关保护规划要求的前提下，保护责任人按照本条例第三十四条第一项的规定对历史建筑、传统风貌建筑进行多种功能使用时，按照下列规定执行：", .candidate, ["历史建筑、传统风貌建筑的实际使用用途与权属登记中房屋用途不一致的，应当经市、县（市、区）人民政府自然资源和规划主管部门会同同级文物主管部门批准，并依照有关法律、法规的规定办理相关手续", "不增加历史建筑、传统风貌建筑建筑面积、建筑高度、不扩大其基底面积、不改变其四至关系、不改变外立面或者结构的，无需报请自然资源和规划部门批准"]⟩
theorem rule_25ca18dd5896_37 (e : Evidence) :
    confirmed check_25ca18dd5896_37 e = true ↔ e.sameCase = true ∧ e.common check_25ca18dd5896_37.head = .yes ∧
      (∃ s ∈ check_25ca18dd5896_37.items, matched check_25ca18dd5896_37 e s = true) ∧
      (requiresAll check_25ca18dd5896_37.mode = true → ∀ s ∈ check_25ca18dd5896_37.items, accounted check_25ca18dd5896_37 e s = true) :=
  confirmed_iff check_25ca18dd5896_37 e
set_option maxRecDepth 4096 in
example : tests check_25ca18dd5896_37 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《潍坊市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c2660d293c24
原文节选
第五十条（节选）　本条例下列用语的含义：（一）历史城区，是指历史文化名城中历史文化资源相对集中的区域，一般是历史文化名城所在地的城市建成区中能体现其历史发展过程或某一发展时期风貌的地区；（二）历史文化街区，是指经省人民政府核定公布的保存文物特别丰富、历史建筑集中成片、能够较完整和真实地体现传统格局和历史风貌，并具有一定规模的区域；（三）历史文化名镇、历史文化名村，是指经省人民政府批准公布的保存文物特别丰富且具有重大历史价值或者纪念意义的、能较完整地反映一些历史时期传统风貌和地方民族特色的镇和村；（四）传统村落，是指经国家、省住房城乡建设主管部门公布的形成较早，拥有较丰富的传统文化资源，保存比较完整，具有较高历史、文化、科学、艺术、社会、经济价值的村落；（五）历史地段，是指经县（市、区）人民政府确定公布的能够真实反映一定历史时期传统风貌和民族、地方特色的区域；（六）历史建筑，是指经市、县（市、区）人民政府确定公布的具有一定保护价值能够反映历史风貌和地方特色，未公布为文物保护单位，也未登记为不可移动文物的建（构）筑物；（七）传统风貌建筑，是指由县（市、区）自然资源和规划主管部门确认的，除文物保护单位、历史建筑外，具有一定建成历史，对历史文化名城、历史文化街区、历史地段等的整体风貌特征形成具有价值和意义的建（构）筑物。
连续编号分项核对·列举事项的分项归属
-/
def check_25ca18dd5896_50 : Rule :=
  ⟨"本条例下列用语的含义：", .candidate, ["历史城区，是指历史文化名城中历史文化资源相对集中的区域，一般是历史文化名城所在地的城市建成区中能体现其历史发展过程或某一发展时期风貌的地区", "历史文化街区，是指经省人民政府核定公布的保存文物特别丰富、历史建筑集中成片、能够较完整和真实地体现传统格局和历史风貌，并具有一定规模的区域", "历史文化名镇、历史文化名村，是指经省人民政府批准公布的保存文物特别丰富且具有重大历史价值或者纪念意义的、能较完整地反映一些历史时期传统风貌和地方民族特色的镇和村", "传统村落，是指经国家、省住房城乡建设主管部门公布的形成较早，拥有较丰富的传统文化资源，保存比较完整，具有较高历史、文化、科学、艺术、社会、经济价值的村落", "历史地段，是指经县（市、区）人民政府确定公布的能够真实反映一定历史时期传统风貌和民族、地方特色的区域", "历史建筑，是指经市、县（市、区）人民政府确定公布的具有一定保护价值能够反映历史风貌和地方特色，未公布为文物保护单位，也未登记为不可移动文物的建（构）筑物", "传统风貌建筑，是指由县（市、区）自然资源和规划主管部门确认的，除文物保护单位、历史建筑外，具有一定建成历史，对历史文化名城、历史文化街区、历史地段等的整体风貌特征形成具有价值和意义的建（构）筑物"]⟩
theorem rule_25ca18dd5896_50 (e : Evidence) :
    confirmed check_25ca18dd5896_50 e = true ↔ e.sameCase = true ∧ e.common check_25ca18dd5896_50.head = .yes ∧
      (∃ s ∈ check_25ca18dd5896_50.items, matched check_25ca18dd5896_50 e s = true) ∧
      (requiresAll check_25ca18dd5896_50.mode = true → ∀ s ∈ check_25ca18dd5896_50.items, accounted check_25ca18dd5896_50 e s = true) :=
  confirmed_iff check_25ca18dd5896_50 e
set_option maxRecDepth 4096 in
example : tests check_25ca18dd5896_50 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《潍坊市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075beaefc7c0a
原文节选
第十三条（节选）　下列区域城市绿线的调整，不得减少绿线范围内的绿地面积：（一）综合公园、专类公园等公园绿地；（二）重要的防护绿地；（三）城市风貌保护区、饮用水源地保护区、湿地以及其他对本市生态环境保护有重要意义的绿地；（四）法律法规规章规定的其他区域。
连续编号分项核对·列举事项的分项归属
-/
def check_4dd4e4997210_13 : Rule :=
  ⟨"下列区域城市绿线的调整，不得减少绿线范围内的绿地面积：", .candidate, ["综合公园、专类公园等公园绿地", "重要的防护绿地", "城市风貌保护区、饮用水源地保护区、湿地以及其他对本市生态环境保护有重要意义的绿地", "法律法规规章规定的其他区域"]⟩
theorem rule_4dd4e4997210_13 (e : Evidence) :
    confirmed check_4dd4e4997210_13 e = true ↔ e.sameCase = true ∧ e.common check_4dd4e4997210_13.head = .yes ∧
      (∃ s ∈ check_4dd4e4997210_13.items, matched check_4dd4e4997210_13 e s = true) ∧
      (requiresAll check_4dd4e4997210_13.mode = true → ∀ s ∈ check_4dd4e4997210_13.items, accounted check_4dd4e4997210_13 e s = true) :=
  confirmed_iff check_4dd4e4997210_13 e
set_option maxRecDepth 4096 in
example : tests check_4dd4e4997210_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《潍坊市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075beaefc7c0a
原文节选
第二十四条（节选）　城市绿地养护责任人按照下列规定确定：（一）政府投资建设的公园绿地、广场用地、城市道路绿地等公共绿化，在建设质保期内由建设单位负责，验收合格后交由城市绿化专业养护单位或者城市绿化行政主管部门委托的单位负责；（二）单位附属绿地，由单位负责；（三）公路、铁路、河道、湖泊、水库、海岸带等用地范围内的绿地由相关管理部门或者单位负责；（四）建设工程范围内保留的树木，在建设期间由建设单位负责；（五）居住区绿地，实行物业管理的，由业主或者业主委托物业服务企业负责；未实行物业管理的，由产权人或者管理单位负责；（六）闲置土地和半年内未开工建设的建设项目用地的绿化，由土地使用权人、管理人或者建设单位负责。
连续编号分项核对·列举事项的分项归属
-/
def check_4dd4e4997210_24 : Rule :=
  ⟨"城市绿地养护责任人按照下列规定确定：", .candidate, ["政府投资建设的公园绿地、广场用地、城市道路绿地等公共绿化，在建设质保期内由建设单位负责，验收合格后交由城市绿化专业养护单位或者城市绿化行政主管部门委托的单位负责", "单位附属绿地，由单位负责", "公路、铁路、河道、湖泊、水库、海岸带等用地范围内的绿地由相关管理部门或者单位负责", "建设工程范围内保留的树木，在建设期间由建设单位负责", "居住区绿地，实行物业管理的，由业主或者业主委托物业服务企业负责；未实行物业管理的，由产权人或者管理单位负责", "闲置土地和半年内未开工建设的建设项目用地的绿化，由土地使用权人、管理人或者建设单位负责"]⟩
theorem rule_4dd4e4997210_24 (e : Evidence) :
    confirmed check_4dd4e4997210_24 e = true ↔ e.sameCase = true ∧ e.common check_4dd4e4997210_24.head = .yes ∧
      (∃ s ∈ check_4dd4e4997210_24.items, matched check_4dd4e4997210_24 e s = true) ∧
      (requiresAll check_4dd4e4997210_24.mode = true → ∀ s ∈ check_4dd4e4997210_24.items, accounted check_4dd4e4997210_24 e s = true) :=
  confirmed_iff check_4dd4e4997210_24 e
set_option maxRecDepth 4096 in
example : tests check_4dd4e4997210_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《潍坊市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3573210a31c0
原文节选
第八条（节选）　市、县（市、区）人民政府民政部门是居家和社区养老服务工作的主管部门，负责统筹推进、督促指导和监督管理，并做好下列工作：（一）指导协调老年人权益保障工作，推动制定和落实老年人优待政策；（二）指导养老服务人才队伍建设，组织开展居家和社区养老服务活动；（三）加强对养老服务组织的监督管理，指导落实安全责任和防范措施；（四）建立居家和社区养老服务需求评估和工作评估机制，依据评估结果对有关政策进行调整；（五）其他居家和社区养老服务相关工作。
连续编号分项核对·列举事项的分项归属
-/
def check_00a3dc253861_8 : Rule :=
  ⟨"市、县（市、区）人民政府民政部门是居家和社区养老服务工作的主管部门，负责统筹推进、督促指导和监督管理，并做好下列工作：", .candidate, ["指导协调老年人权益保障工作，推动制定和落实老年人优待政策", "指导养老服务人才队伍建设，组织开展居家和社区养老服务活动", "加强对养老服务组织的监督管理，指导落实安全责任和防范措施", "建立居家和社区养老服务需求评估和工作评估机制，依据评估结果对有关政策进行调整", "其他居家和社区养老服务相关工作"]⟩
theorem rule_00a3dc253861_8 (e : Evidence) :
    confirmed check_00a3dc253861_8 e = true ↔ e.sameCase = true ∧ e.common check_00a3dc253861_8.head = .yes ∧
      (∃ s ∈ check_00a3dc253861_8.items, matched check_00a3dc253861_8 e s = true) ∧
      (requiresAll check_00a3dc253861_8.mode = true → ∀ s ∈ check_00a3dc253861_8.items, accounted check_00a3dc253861_8 e s = true) :=
  confirmed_iff check_00a3dc253861_8 e
set_option maxRecDepth 4096 in
example : tests check_00a3dc253861_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《潍坊市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3573210a31c0
原文节选
第十条（节选）　镇人民政府、街道办事处负责组织实施本辖区内下列居家和社区养老服务工作：（一）支持村民委员会、居民委员会开展居家和社区养老服务有关活动；（二）配合有关单位做好政策宣传、信息调查、设施建设、监督管理等工作；（三）支持养老服务机构、基层医疗卫生机构、企业事业单位、志愿服务组织以及其他社会组织依法开展居家和社区养老服务活动；（四）其他居家和社区养老服务相关工作。
连续编号分项核对·列举事项的分项归属
-/
def check_00a3dc253861_10 : Rule :=
  ⟨"镇人民政府、街道办事处负责组织实施本辖区内下列居家和社区养老服务工作：", .candidate, ["支持村民委员会、居民委员会开展居家和社区养老服务有关活动", "配合有关单位做好政策宣传、信息调查、设施建设、监督管理等工作", "支持养老服务机构、基层医疗卫生机构、企业事业单位、志愿服务组织以及其他社会组织依法开展居家和社区养老服务活动", "其他居家和社区养老服务相关工作"]⟩
theorem rule_00a3dc253861_10 (e : Evidence) :
    confirmed check_00a3dc253861_10 e = true ↔ e.sameCase = true ∧ e.common check_00a3dc253861_10.head = .yes ∧
      (∃ s ∈ check_00a3dc253861_10.items, matched check_00a3dc253861_10 e s = true) ∧
      (requiresAll check_00a3dc253861_10.mode = true → ∀ s ∈ check_00a3dc253861_10.items, accounted check_00a3dc253861_10 e s = true) :=
  confirmed_iff check_00a3dc253861_10 e
set_option maxRecDepth 4096 in
example : tests check_00a3dc253861_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《潍坊市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3573210a31c0
原文节选
第二十六条（节选）　市、县（市、区）人民政府卫生健康部门应当指导并督促承担基本公共卫生服务项目的基层医疗卫生机构为老年人提供下列服务：（一）建立健康档案，开展家庭医生签约服务，提供疾病预防、健康评估、医疗咨询等服务；（二）提供常见病和多发病的诊疗以及接收医院转诊患者、向医院转诊超出自身服务能力的患者等基本医疗服务；（三）根据需要与养老服务机构签约合作，在符合条件的养老服务机构内提供医疗服务；（四）合理利用医养资源，科学配置病床与养老床位数量，根据医疗卫生机构功能和定位开展安宁疗护服务。
连续编号分项核对·列举事项的分项归属
-/
def check_00a3dc253861_26 : Rule :=
  ⟨"市、县（市、区）人民政府卫生健康部门应当指导并督促承担基本公共卫生服务项目的基层医疗卫生机构为老年人提供下列服务：", .candidate, ["建立健康档案，开展家庭医生签约服务，提供疾病预防、健康评估、医疗咨询等服务", "提供常见病和多发病的诊疗以及接收医院转诊患者、向医院转诊超出自身服务能力的患者等基本医疗服务", "根据需要与养老服务机构签约合作，在符合条件的养老服务机构内提供医疗服务", "合理利用医养资源，科学配置病床与养老床位数量，根据医疗卫生机构功能和定位开展安宁疗护服务"]⟩
theorem rule_00a3dc253861_26 (e : Evidence) :
    confirmed check_00a3dc253861_26 e = true ↔ e.sameCase = true ∧ e.common check_00a3dc253861_26.head = .yes ∧
      (∃ s ∈ check_00a3dc253861_26.items, matched check_00a3dc253861_26 e s = true) ∧
      (requiresAll check_00a3dc253861_26.mode = true → ∀ s ∈ check_00a3dc253861_26.items, accounted check_00a3dc253861_26 e s = true) :=
  confirmed_iff check_00a3dc253861_26 e
set_option maxRecDepth 4096 in
example : tests check_00a3dc253861_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《潍坊市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3573210a31c0
原文节选
第四十条（节选）　市、县（市、区）人民政府应当采取下列措施，建立养老服务从业人员培养、使用、评价、激励机制，逐步改善和提高养老服务从业人员的待遇：（一）支持本市高等学校、职业院校（含技工院校）开设养老服务相关专业，对从事养老服务工作的毕业生按照有关规定给予入职补贴；（二）实施养老服务从业人员职称评定、聘用、职业技能等级认定制度，完善薪酬和福利保障机制，将行业紧缺、高技能的养老服务从业人员纳入本市人才评选项目，按照有关规定享受相关优待政策；（三）鼓励医护人员到养老机构设立的医疗机构执业，与医疗卫生机构同类专业技术人员在继续教育、职业技能培训、职称评定等方面享有同等待遇；（四）对符合条件的养老服务从业人员，按照有关规定给予相关补贴等；（五）国家和省、市规定的其他措施。
连续编号分项核对·列举事项的分项归属
-/
def check_00a3dc253861_40 : Rule :=
  ⟨"市、县（市、区）人民政府应当采取下列措施，建立养老服务从业人员培养、使用、评价、激励机制，逐步改善和提高养老服务从业人员的待遇：", .candidate, ["支持本市高等学校、职业院校（含技工院校）开设养老服务相关专业，对从事养老服务工作的毕业生按照有关规定给予入职补贴", "实施养老服务从业人员职称评定、聘用、职业技能等级认定制度，完善薪酬和福利保障机制，将行业紧缺、高技能的养老服务从业人员纳入本市人才评选项目，按照有关规定享受相关优待政策", "鼓励医护人员到养老机构设立的医疗机构执业，与医疗卫生机构同类专业技术人员在继续教育、职业技能培训、职称评定等方面享有同等待遇", "对符合条件的养老服务从业人员，按照有关规定给予相关补贴等", "国家和省、市规定的其他措施"]⟩
theorem rule_00a3dc253861_40 (e : Evidence) :
    confirmed check_00a3dc253861_40 e = true ↔ e.sameCase = true ∧ e.common check_00a3dc253861_40.head = .yes ∧
      (∃ s ∈ check_00a3dc253861_40.items, matched check_00a3dc253861_40 e s = true) ∧
      (requiresAll check_00a3dc253861_40.mode = true → ∀ s ∈ check_00a3dc253861_40.items, accounted check_00a3dc253861_40 e s = true) :=
  confirmed_iff check_00a3dc253861_40 e
set_option maxRecDepth 4096 in
example : tests check_00a3dc253861_40 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《潍坊市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761ff29a0117
原文节选
第三条（节选）　本市行政区域内，下列文物受法律保护：（一）具有历史、艺术、科学价值的古文化遗址、古墓葬、古建筑、石窟寺和石刻、壁画；（二）与重要历史时期、重大历史事件或者著名人物密切相关的，以及具有重要纪念意义、教育意义或者史料价值的近现代重要史迹、实物、代表性建筑；（三）历史上各时代珍贵的艺术品、工艺美术品；（四）历史上各时代重要的文献资料以及具有历史、艺术、科学价值的手稿、图书资料和影音像资料等；（五）反映历史上各时代、各民族社会制度、社会生产、社会生活的代表性实物。
连续编号分项核对·列举事项的分项归属
-/
def check_5ff8c5397f83_3 : Rule :=
  ⟨"本市行政区域内，下列文物受法律保护：", .candidate, ["具有历史、艺术、科学价值的古文化遗址、古墓葬、古建筑、石窟寺和石刻、壁画", "与重要历史时期、重大历史事件或者著名人物密切相关的，以及具有重要纪念意义、教育意义或者史料价值的近现代重要史迹、实物、代表性建筑", "历史上各时代珍贵的艺术品、工艺美术品", "历史上各时代重要的文献资料以及具有历史、艺术、科学价值的手稿、图书资料和影音像资料等", "反映历史上各时代、各民族社会制度、社会生产、社会生活的代表性实物"]⟩
theorem rule_5ff8c5397f83_3 (e : Evidence) :
    confirmed check_5ff8c5397f83_3 e = true ↔ e.sameCase = true ∧ e.common check_5ff8c5397f83_3.head = .yes ∧
      (∃ s ∈ check_5ff8c5397f83_3.items, matched check_5ff8c5397f83_3 e s = true) ∧
      (requiresAll check_5ff8c5397f83_3.mode = true → ∀ s ∈ check_5ff8c5397f83_3.items, accounted check_5ff8c5397f83_3 e s = true) :=
  confirmed_iff check_5ff8c5397f83_3 e
set_option maxRecDepth 4096 in
example : tests check_5ff8c5397f83_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《潍坊市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761ff29a0117
原文节选
第十六条（节选）　不可移动文物保护管理责任人有权依法合理利用不可移动文物，享有相关收益，并遵守下列规定：（一）负责不可移动文物的修缮、保养及安全管理；（二）不得擅自改变不可移动文物原建筑立面、结构体系、色彩色调、基本平面布局和有特色的内部装饰等，确需进行装饰、装修的，应当依法履行审批程序；（三）不得损毁、擅自改建、添建或者拆除与不可移动文物相关的建筑物以及其他设施，确需进行改建、添建或者拆除的，应当依法履行审批程序；（四）不得擅自改变文物保护单位的用途和管理体制，确需变更的，应当依法履行审批程序；（五）不得以文物利用为名过度开发经营、拆真建假，影响文物安全；（六）发现危害不可移动文物安全的险情时，立即采取救护措施并向所在地的文化和旅游部门报告；（七）法律、法规规定的其他保护责任。
连续编号分项核对·列举事项的分项归属
-/
def check_5ff8c5397f83_16 : Rule :=
  ⟨"不可移动文物保护管理责任人有权依法合理利用不可移动文物，享有相关收益，并遵守下列规定：", .candidate, ["负责不可移动文物的修缮、保养及安全管理", "不得擅自改变不可移动文物原建筑立面、结构体系、色彩色调、基本平面布局和有特色的内部装饰等，确需进行装饰、装修的，应当依法履行审批程序", "不得损毁、擅自改建、添建或者拆除与不可移动文物相关的建筑物以及其他设施，确需进行改建、添建或者拆除的，应当依法履行审批程序", "不得擅自改变文物保护单位的用途和管理体制，确需变更的，应当依法履行审批程序", "不得以文物利用为名过度开发经营、拆真建假，影响文物安全", "发现危害不可移动文物安全的险情时，立即采取救护措施并向所在地的文化和旅游部门报告", "法律、法规规定的其他保护责任"]⟩
theorem rule_5ff8c5397f83_16 (e : Evidence) :
    confirmed check_5ff8c5397f83_16 e = true ↔ e.sameCase = true ∧ e.common check_5ff8c5397f83_16.head = .yes ∧
      (∃ s ∈ check_5ff8c5397f83_16.items, matched check_5ff8c5397f83_16 e s = true) ∧
      (requiresAll check_5ff8c5397f83_16.mode = true → ∀ s ∈ check_5ff8c5397f83_16.items, accounted check_5ff8c5397f83_16 e s = true) :=
  confirmed_iff check_5ff8c5397f83_16 e
set_option maxRecDepth 4096 in
example : tests check_5ff8c5397f83_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文节选
第五条（节选）　市住房和城乡建设主管部门负责本市行政区域内物业管理活动的监督管理工作，履行下列职责：（一）制定或者拟定物业管理相关政策并组织实施；（二）指导和监督县（市、区）住房和城乡建设主管部门开展物业管理工作；（三）指导和监督专项维修资金的筹集、管理和使用；（四）制定临时管理规约、管理规约、业主大会议事规则、物业服务合同等示范文本；（五）制定物业服务标准、服务质量评价办法；（六）建立全市统一的智慧物业管理服务平台，提供信息查询、服务质量评价、电子投票、信用监管和物业招投标管理等服务；（七）指导旧住宅区的改造工作；（八）其他监督管理职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_979647aa11db_5 : Rule :=
  ⟨"市住房和城乡建设主管部门负责本市行政区域内物业管理活动的监督管理工作，履行下列职责：", .role, ["制定或者拟定物业管理相关政策并组织实施", "指导和监督县（市、区）住房和城乡建设主管部门开展物业管理工作", "指导和监督专项维修资金的筹集、管理和使用", "制定临时管理规约、管理规约、业主大会议事规则、物业服务合同等示范文本", "制定物业服务标准、服务质量评价办法", "建立全市统一的智慧物业管理服务平台，提供信息查询、服务质量评价、电子投票、信用监管和物业招投标管理等服务", "指导旧住宅区的改造工作", "其他监督管理职责"]⟩
theorem rule_979647aa11db_5 (e : Evidence) :
    confirmed check_979647aa11db_5 e = true ↔ e.sameCase = true ∧ e.common check_979647aa11db_5.head = .yes ∧
      (∃ s ∈ check_979647aa11db_5.items, matched check_979647aa11db_5 e s = true) ∧
      (requiresAll check_979647aa11db_5.mode = true → ∀ s ∈ check_979647aa11db_5.items, accounted check_979647aa11db_5 e s = true) :=
  confirmed_iff check_979647aa11db_5 e
set_option maxRecDepth 4096 in
example : tests check_979647aa11db_5 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文节选
第二十六条（节选）　本条例所称业主还包括：（一）尚未登记取得所有权，但是基于买卖、赠与、征收补偿等旨在转移所有权的行为已经合法占有建筑物专有部分的单位或者个人；（二）因人民法院、仲裁机构的生效法律文书取得建筑物专有部分所有权的单位或者个人；（三）因继承取得建筑物专有部分所有权的个人；（四）因合法建造取得建筑物专有部分所有权的单位或者个人；（五）其他符合法律法规规定的单位或者个人。
连续编号分项核对·列举事项的分项归属
-/
def check_979647aa11db_26 : Rule :=
  ⟨"本条例所称业主还包括：", .candidate, ["尚未登记取得所有权，但是基于买卖、赠与、征收补偿等旨在转移所有权的行为已经合法占有建筑物专有部分的单位或者个人", "因人民法院、仲裁机构的生效法律文书取得建筑物专有部分所有权的单位或者个人", "因继承取得建筑物专有部分所有权的个人", "因合法建造取得建筑物专有部分所有权的单位或者个人", "其他符合法律法规规定的单位或者个人"]⟩
theorem rule_979647aa11db_26 (e : Evidence) :
    confirmed check_979647aa11db_26 e = true ↔ e.sameCase = true ∧ e.common check_979647aa11db_26.head = .yes ∧
      (∃ s ∈ check_979647aa11db_26.items, matched check_979647aa11db_26 e s = true) ∧
      (requiresAll check_979647aa11db_26.mode = true → ∀ s ∈ check_979647aa11db_26.items, accounted check_979647aa11db_26 e s = true) :=
  confirmed_iff check_979647aa11db_26 e
set_option maxRecDepth 4096 in
example : tests check_979647aa11db_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文节选
第四十一条（节选）　遇有执行紧急任务的警车、消防车、救护车、工程救险车，其他车辆和行人应当在确保安全的前提下按照下列规定让行：（一）同车道行驶的前方车辆应当及时变更车道;（二）相邻车道行驶的车辆应当减速慢行，注意避让;（三）通过交叉路口时，等待执行紧急任务的车辆通过后再通行。
连续编号分项核对·列举事项的分项归属
-/
def check_3b38080ff161_41 : Rule :=
  ⟨"遇有执行紧急任务的警车、消防车、救护车、工程救险车，其他车辆和行人应当在确保安全的前提下按照下列规定让行：", .candidate, ["同车道行驶的前方车辆应当及时变更车道", "相邻车道行驶的车辆应当减速慢行，注意避让", "通过交叉路口时，等待执行紧急任务的车辆通过后再通行"]⟩
theorem rule_3b38080ff161_41 (e : Evidence) :
    confirmed check_3b38080ff161_41 e = true ↔ e.sameCase = true ∧ e.common check_3b38080ff161_41.head = .yes ∧
      (∃ s ∈ check_3b38080ff161_41.items, matched check_3b38080ff161_41 e s = true) ∧
      (requiresAll check_3b38080ff161_41.mode = true → ∀ s ∈ check_3b38080ff161_41.items, accounted check_3b38080ff161_41 e s = true) :=
  confirmed_iff check_3b38080ff161_41 e
set_option maxRecDepth 4096 in
example : tests check_3b38080ff161_41 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
