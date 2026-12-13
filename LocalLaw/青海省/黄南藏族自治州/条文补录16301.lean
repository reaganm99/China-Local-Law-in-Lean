import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《黄南藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b570d9b15712
原文节选
第二十三条（节选）　传统村落保护区禁止下列行为：（一）擅自改变传统建筑外观形象、原有结构、整体风貌；（二）损坏或者擅自迁移、拆除历史建筑物或者拆卸、损坏传统建筑构件；
按引导语核对前两项禁止事项
-/
def check_7bc50d582a7c_23 : Rule :=
  ⟨"传统村落保护区禁止下列行为", .ban, "擅自改变传统建筑外观形象、原有结构、整体风貌", "损坏或者擅自迁移、拆除历史建筑物或者拆卸、损坏传统建筑构件"⟩
theorem rule_7bc50d582a7c_23 (e : Evidence) (i : Position) :
    review check_7bc50d582a7c_23 e i = .prohibited ↔
    e.applies check_7bc50d582a7c_23 i (words check_7bc50d582a7c_23 i) = .yes ∧
    e.fact check_7bc50d582a7c_23 i (words check_7bc50d582a7c_23 i) = .yes :=
  positive_iff check_7bc50d582a7c_23 e i
example : tests check_7bc50d582a7c_23 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《黄南藏族自治州平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01935343191a7af0
原文节选
第四十四条（节选）　有关地区、部门和单位违反本条例规定，未履行或者未正确履行平安建设职责，有下列情形之一的，可以由自治州、县（市）平安建设组织协调机构予以约谈、通报、挂牌督办，并责令限期整改；情节严重的，由有权机关按照有关规定对负有责任的领导人员和直接责任人员予以处理：（一）因组织领导不力、平安建设措施落实不到位，发生影响政治安全、社会稳定、危害国家安全案（事）件，造成严重后果的；（二）发生重特大刑事案件、群体性事件、生态环境安全事件、公共安全事件、安全生产事故的；
按引导语核对前两项的归属
-/
def check_f6c8d4063a37_44 : Rule :=
  ⟨"有关地区、部门和单位违反本条例规定，未履行或者未正确履行平安建设职责，有下列情形之一的，可以由自治州、县（市）平安建设组织协调机构予以约谈、通报、挂牌督办，并责令限期整改；情节严重的，由有权机关按照有关规定对负有责任的领导人员和直接责任人员予以处理", .member, "因组织领导不力、平安建设措施落实不到位，发生影响政治安全、社会稳定、危害国家安全案（事）件，造成严重后果的", "发生重特大刑事案件、群体性事件、生态环境安全事件、公共安全事件、安全生产事故的"⟩
theorem rule_f6c8d4063a37_44 (e : Evidence) (i : Position) :
    review check_f6c8d4063a37_44 e i = .listed ↔
    e.applies check_f6c8d4063a37_44 i (words check_f6c8d4063a37_44 i) = .yes ∧
    e.fact check_f6c8d4063a37_44 i (words check_f6c8d4063a37_44 i) = .yes :=
  positive_iff check_f6c8d4063a37_44 e i
example : tests check_f6c8d4063a37_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黄南藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018358ef4995303e
原文节选
第十九条（节选）　除法律法规已有规定外，在河流、湖泊、水库、渠道等保护范围内，禁止下列行为：（一）非法排放生产和生活污水；（二）倾倒生产生活和建筑垃圾；
按引导语核对前两项的归属
-/
def check_77c69c4c8cf1_19 : Rule :=
  ⟨"除法律法规已有规定外，在河流、湖泊、水库、渠道等保护范围内，禁止下列行为", .member, "非法排放生产和生活污水", "倾倒生产生活和建筑垃圾"⟩
theorem rule_77c69c4c8cf1_19 (e : Evidence) (i : Position) :
    review check_77c69c4c8cf1_19 e i = .listed ↔
    e.applies check_77c69c4c8cf1_19 i (words check_77c69c4c8cf1_19 i) = .yes ∧
    e.fact check_77c69c4c8cf1_19 i (words check_77c69c4c8cf1_19 i) = .yes :=
  positive_iff check_77c69c4c8cf1_19 e i
example : tests check_77c69c4c8cf1_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黄南藏族自治州草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332ef1a850f72
原文节选
第九条（节选）　禁止在草原上实施下列行为：（一）非法开垦草原，擅自进行非草原建设或者擅自改变草原用途；（二）毁坏围栏、人畜饮水等草原建设基本设施；
按引导语核对前两项禁止事项
-/
def check_d4116681597b_9 : Rule :=
  ⟨"禁止在草原上实施下列行为", .ban, "非法开垦草原，擅自进行非草原建设或者擅自改变草原用途", "毁坏围栏、人畜饮水等草原建设基本设施"⟩
theorem rule_d4116681597b_9 (e : Evidence) (i : Position) :
    review check_d4116681597b_9 e i = .prohibited ↔
    e.applies check_d4116681597b_9 i (words check_d4116681597b_9 i) = .yes ∧
    e.fact check_d4116681597b_9 i (words check_d4116681597b_9 i) = .yes :=
  positive_iff check_d4116681597b_9 e i
example : tests check_d4116681597b_9 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《黄南藏族自治州草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332ef1a850f72
原文节选
第二十五条（节选）　有下列行为之一的，由州、县林业和草原行政主管部门按照下列规定处罚:（一）非法开垦草原的，责令停止违法行为，限期恢复植被，没收非法财物和违法所得，并处以违法所得三倍以上五倍以下的罚款；没有违法所得的，处以五千元以上五万元以下的罚款；给草原承包者、使用者造成损失的，依法承担赔偿责任；（二）未经批准占用或者使用草原，擅自进行非草原建设或者擅自改变草原用途的，责令退还非法占用或者使用的草原，限期改正，恢复草原植被，处以草原被非法使用前三年平均产值六倍以上十二倍以下的罚款；
按引导语核对前两项的归属
-/
def check_d4116681597b_25 : Rule :=
  ⟨"有下列行为之一的，由州、县林业和草原行政主管部门按照下列规定处罚", .member, "非法开垦草原的，责令停止违法行为，限期恢复植被，没收非法财物和违法所得，并处以违法所得三倍以上五倍以下的罚款；没有违法所得的，处以五千元以上五万元以下的罚款；给草原承包者、使用者造成损失的，依法承担赔偿责任", "未经批准占用或者使用草原，擅自进行非草原建设或者擅自改变草原用途的，责令退还非法占用或者使用的草原，限期改正，恢复草原植被，处以草原被非法使用前三年平均产值六倍以上十二倍以下的罚款"⟩
theorem rule_d4116681597b_25 (e : Evidence) (i : Position) :
    review check_d4116681597b_25 e i = .listed ↔
    e.applies check_d4116681597b_25 i (words check_d4116681597b_25 i) = .yes ∧
    e.fact check_d4116681597b_25 i (words check_d4116681597b_25 i) = .yes :=
  positive_iff check_d4116681597b_25 e i
example : tests check_d4116681597b_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黄南藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443e159a06ec5
原文节选
第二十五条（节选）　自治州、县（市）人民政府及其文化和旅游主管部门应当按照代表性项目保护规划要求和非物质文化遗产的属性及存续状况，实行分类保护：（一）对濒临消失的代表性项目制定专项抢救保护方案，优先安排专项资金，采取特殊措施培养传承人等方式，实行抢救性保护；（二）对具有生产性技艺和社会需求的唐卡、藏医药等代表性项目，通过特色优势产业培育等方式予以合理利用，实行生产性保护；
按引导语核对前两项的归属
-/
def check_dd80a416f643_25 : Rule :=
  ⟨"自治州、县（市）人民政府及其文化和旅游主管部门应当按照代表性项目保护规划要求和非物质文化遗产的属性及存续状况，实行分类保护", .member, "对濒临消失的代表性项目制定专项抢救保护方案，优先安排专项资金，采取特殊措施培养传承人等方式，实行抢救性保护", "对具有生产性技艺和社会需求的唐卡、藏医药等代表性项目，通过特色优势产业培育等方式予以合理利用，实行生产性保护"⟩
theorem rule_dd80a416f643_25 (e : Evidence) (i : Position) :
    review check_dd80a416f643_25 e i = .listed ↔
    e.applies check_dd80a416f643_25 i (words check_dd80a416f643_25 i) = .yes ∧
    e.fact check_dd80a416f643_25 i (words check_dd80a416f643_25 i) = .yes :=
  positive_iff check_dd80a416f643_25 e i
example : tests check_dd80a416f643_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
