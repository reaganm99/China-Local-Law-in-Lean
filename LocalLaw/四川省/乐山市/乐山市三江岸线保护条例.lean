import Std

/- 《乐山市三江岸线保护条例》
乐山市人民代表大会常务委员会 · 索引公布日 2026-08-07，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13eafcd88458e
-/

namespace LocalLaw.«四川省».«乐山市».«乐山市三江岸线保护条例»

/- 原文
第二条　乐山市行政区域内三江干流河道管理范围边界向陆域水平延伸一定距离的区域，属于三江岸线保护控制区，其规划、保护、利用、管理等活动，适用本条例。
河道管理范围边界内的区域按照《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国河道管理条例》等有关法律法规的规定执行。
法律法规对乐山大佛风景名胜区、沙湾大渡河国家湿地公园、饮用水水源保护区等特定地理区域、空间涉及三江岸线保护的规定严于本条例规定的，严格执行有关法律法规的规定。
-/

/- 岸线保护控制区及特定地域。在控制区开展规划、保护、利用或管理适用本条例，特定地域适用更严格规定。 -/
def art2Rule (controlZone coveredActivity specialArea stricter : Bool) : Bool :=
  controlZone && coveredActivity && specialArea && stricter

theorem stricterSpecificProtectionApplies (controlZone coveredActivity specialArea stricter : Bool)
    (h : (controlZone && coveredActivity && specialArea && stricter) = true) : art2Rule controlZone coveredActivity specialArea stricter = true := by
  exact h

example : art2Rule true true true true = true := by decide
example : art2Rule true true true false = false := by decide

/- 原文
第七条　严格保护区，是需要实行特殊保护的滨水开敞空间，除事关公共安全及公众利益的生态环境保护、综合立体交通、防灾减灾、休闲健身、历史文化保护传承利用等必要的公共服务设施、基础设施以及国家和省重大项目建设外，禁止从事其他任何开发性、生产性建设活动。
严格保护区内，除军事管理区、港口作业区、临港装备制造作业区等经依法批准封闭的特殊管理区外，任何组织和个人不得占用三江岸线破坏滨水开敞空间的连通性和完整性。
严格保护区内既有的建（构）筑物及其设施和建设项目，由市、县级人民政府或其确定的主管部门采取措施，实行分区分类管控。不符合三江岸线保护要求的，依法依规逐步予以搬迁；应当给予补偿的，按照有关法律法规的规定执行。
-/

/- 严格保护区开发性或生产性建设。严格保护区禁止开发性、生产性建设，法定必要公共服务设施、基础设施和国家、省重大项目属于例外。 -/
def art7Rule (strictZone developmentalOrProductive publicFacility majorProject : Bool) : Bool :=
  strictZone && developmentalOrProductive && !publicFacility && !majorProject

theorem strictZoneDevelopmentProhibited (strictZone developmentalOrProductive publicFacility majorProject : Bool)
    (h : (strictZone && developmentalOrProductive && !publicFacility && !majorProject) = true) : art7Rule strictZone developmentalOrProductive publicFacility majorProject = true := by
  exact h

example : art7Rule true true false false = true := by decide
example : art7Rule true true false true = false := by decide

/- 原文
第十五条　市、县级人民政府应当坚持山水林田湖草整体保护、系统修复、综合治理，根据三江岸线保护规划制定岸线生态保护修复、造林绿化等方案，以自然恢复为主、自然恢复与人工修复相结合，组织实施重大生态环境修复工程，加强森林、河流、湿地、山体等生态系统保护修复，因地制宜建设沿江生态缓冲带，科学开展国土绿化，建设林水相依、岸绿景美的绿色生态廊道体系，提升生态系统水源涵养、生物多样性、水土保持、固碳增汇、面源污染缓冲消纳等功能，提升生态保护修复的人文属性，增强岸线生态系统的连通性和完整性，筑牢三江岸线生态屏障。
-/

/- 市县级人民政府岸线修复方案。市县级人民政府应依规划制定修复方案，以自然恢复为主并结合人工修复。 -/
def art15Rule (followsPlan naturePrimary combinesAssistedRecovery : Bool) : Bool :=
  followsPlan && naturePrimary && combinesAssistedRecovery

theorem shorelineRestorationPrinciplesMet (followsPlan naturePrimary combinesAssistedRecovery : Bool)
    (h : (followsPlan && naturePrimary && combinesAssistedRecovery) = true) : art15Rule followsPlan naturePrimary combinesAssistedRecovery = true := by
  exact h

example : art15Rule true true true = true := by decide
example : art15Rule true false true = false := by decide

end LocalLaw.«四川省».«乐山市».«乐山市三江岸线保护条例»
