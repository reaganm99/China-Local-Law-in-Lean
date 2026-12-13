import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《黄南藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b570d9b15712
原文节选
第十六条（节选）　传统村落应当实施整体保护，体现当地民族传统特色、地域特色，保持村落传统格局、传统建筑、历史风貌及周边环境、景观要素的完整性，体现文化遗产形态、内涵和村民生产生活的真实性，促进传统文化、生态环境、经济发展的延续性。
同一义务下的连续要求记录
-/
def check_7bc50d582a7c_16 : Rule :=
  ⟨"传统村落", ["实施整体保护", "体现当地民族传统特色、地域特色", "保持村落传统格局、传统建筑、历史风貌及周边环境、景观要素的完整性", "体现文化遗产形态、内涵和村民生产生活的真实性", "促进传统文化、生态环境、经济发展的延续性"]⟩
theorem rule_7bc50d582a7c_16 (e : Evidence) :
    complete check_7bc50d582a7c_16 e = true ↔ e.sameCase = true ∧ e.context check_7bc50d582a7c_16.subject = .yes ∧
      (∃ a ∈ check_7bc50d582a7c_16.actions, documented check_7bc50d582a7c_16 e a = true) ∧
      ∀ a ∈ check_7bc50d582a7c_16.actions, e.applicable a = .no ∨ documented check_7bc50d582a7c_16 e a = true :=
  complete_iff check_7bc50d582a7c_16 e
set_option maxRecDepth 4096 in
example : tests check_7bc50d582a7c_16 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《黄南藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b570d9b15712
原文节选
第十七条（节选）　传统村落保护发展应当尊重村民生产生活方式和习惯，保障原籍村民在原址居住的权利，改善传统村落生产生活条件，促进村落原有形态、生活方式的传承。
同一义务下的连续要求记录
-/
def check_7bc50d582a7c_17 : Rule :=
  ⟨"传统村落保护发展", ["尊重村民生产生活方式和习惯", "保障原籍村民在原址居住的权利", "改善传统村落生产生活条件", "促进村落原有形态、生活方式的传承"]⟩
theorem rule_7bc50d582a7c_17 (e : Evidence) :
    complete check_7bc50d582a7c_17 e = true ↔ e.sameCase = true ∧ e.context check_7bc50d582a7c_17.subject = .yes ∧
      (∃ a ∈ check_7bc50d582a7c_17.actions, documented check_7bc50d582a7c_17 e a = true) ∧
      ∀ a ∈ check_7bc50d582a7c_17.actions, e.applicable a = .no ∨ documented check_7bc50d582a7c_17 e a = true :=
  complete_iff check_7bc50d582a7c_17 e
set_option maxRecDepth 4096 in
example : tests check_7bc50d582a7c_17 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《黄南藏族自治州平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01935343191a7af0
原文节选
第三十条（节选）　自治州、县（市）人民政府及其有关部门、人民法院、人民检察院应当坚持和发展新时代“枫桥经验”，按照各自职责承担矛盾纠纷化解责任。
同一义务下的连续要求记录
-/
def check_f6c8d4063a37_30 : Rule :=
  ⟨"自治州、县（市）人民政府及其有关部门、人民法院、人民检察院", ["坚持和发展新时代“枫桥经验”", "按照各自职责承担矛盾纠纷化解责任"]⟩
theorem rule_f6c8d4063a37_30 (e : Evidence) :
    complete check_f6c8d4063a37_30 e = true ↔ e.sameCase = true ∧ e.context check_f6c8d4063a37_30.subject = .yes ∧
      (∃ a ∈ check_f6c8d4063a37_30.actions, documented check_f6c8d4063a37_30 e a = true) ∧
      ∀ a ∈ check_f6c8d4063a37_30.actions, e.applicable a = .no ∨ documented check_f6c8d4063a37_30 e a = true :=
  complete_iff check_f6c8d4063a37_30 e
set_option maxRecDepth 4096 in
example : tests check_f6c8d4063a37_30 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《黄南藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018358ef4995303e
原文节选
第三条（节选）　水资源保护应当遵循生态优先、以人为本、科学规划、统一管理、标本兼治、节约利用的原则，以水定城、以水定地、以水定人、以水定产，统筹优化生产生活生态用水结构。
同一义务下的连续要求记录
-/
def check_77c69c4c8cf1_3 : Rule :=
  ⟨"水资源保护", ["遵循生态优先、以人为本、科学规划、统一管理、标本兼治、节约利用的原则", "以水定城、以水定地、以水定人、以水定产", "统筹优化生产生活生态用水结构"]⟩
theorem rule_77c69c4c8cf1_3 (e : Evidence) :
    complete check_77c69c4c8cf1_3 e = true ↔ e.sameCase = true ∧ e.context check_77c69c4c8cf1_3.subject = .yes ∧
      (∃ a ∈ check_77c69c4c8cf1_3.actions, documented check_77c69c4c8cf1_3 e a = true) ∧
      ∀ a ∈ check_77c69c4c8cf1_3.actions, e.applicable a = .no ∨ documented check_77c69c4c8cf1_3 e a = true :=
  complete_iff check_77c69c4c8cf1_3 e
set_option maxRecDepth 4096 in
example : tests check_77c69c4c8cf1_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《黄南藏族自治州草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332ef1a850f72
原文节选
第十三条（节选）　自治州、县人民政府应当支持建立多元化的运营机制，鼓励科研单位培育适宜当地生长的原生草种，建设企业化草种繁育基地，提高本土草种储备、供给能力。
同一义务下的连续要求记录
-/
def check_d4116681597b_13 : Rule :=
  ⟨"自治州、县人民政府", ["支持建立多元化的运营机制", "鼓励科研单位培育适宜当地生长的原生草种", "建设企业化草种繁育基地", "提高本土草种储备、供给能力"]⟩
theorem rule_d4116681597b_13 (e : Evidence) :
    complete check_d4116681597b_13 e = true ↔ e.sameCase = true ∧ e.context check_d4116681597b_13.subject = .yes ∧
      (∃ a ∈ check_d4116681597b_13.actions, documented check_d4116681597b_13 e a = true) ∧
      ∀ a ∈ check_d4116681597b_13.actions, e.applicable a = .no ∨ documented check_d4116681597b_13 e a = true :=
  complete_iff check_d4116681597b_13 e
set_option maxRecDepth 4096 in
example : tests check_d4116681597b_13 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《黄南藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443e159a06ec5
原文节选
第八条（节选）　自治州、县（市）人民政府应当加强对有关行业协会、学会等的监督管理，督促其按照各自章程，增强行业自律，依法开展非物质文化遗产保护及相关的学术交流、权益维护等活动，并配合相关部门做好非物质文化遗产保护工作。
同一义务下的连续要求记录
-/
def check_dd80a416f643_8 : Rule :=
  ⟨"自治州、县（市）人民政府", ["加强对有关行业协会、学会等的监督管理", "督促其按照各自章程", "增强行业自律", "依法开展非物质文化遗产保护及相关的学术交流、权益维护等活动", "并配合相关部门做好非物质文化遗产保护工作"]⟩
theorem rule_dd80a416f643_8 (e : Evidence) :
    complete check_dd80a416f643_8 e = true ↔ e.sameCase = true ∧ e.context check_dd80a416f643_8.subject = .yes ∧
      (∃ a ∈ check_dd80a416f643_8.actions, documented check_dd80a416f643_8 e a = true) ∧
      ∀ a ∈ check_dd80a416f643_8.actions, e.applicable a = .no ∨ documented check_dd80a416f643_8 e a = true :=
  complete_iff check_dd80a416f643_8 e
set_option maxRecDepth 4096 in
example : tests check_dd80a416f643_8 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《黄南藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443e159a06ec5
原文节选
第九条（节选）　自治州、县（市）人民政府应当加强对非物质文化遗产保护工作的宣传，提高全社会保护非物质文化遗产的意识。
同一义务下的连续要求记录
-/
def check_dd80a416f643_9 : Rule :=
  ⟨"自治州、县（市）人民政府", ["加强对非物质文化遗产保护工作的宣传", "提高全社会保护非物质文化遗产的意识"]⟩
theorem rule_dd80a416f643_9 (e : Evidence) :
    complete check_dd80a416f643_9 e = true ↔ e.sameCase = true ∧ e.context check_dd80a416f643_9.subject = .yes ∧
      (∃ a ∈ check_dd80a416f643_9.actions, documented check_dd80a416f643_9 e a = true) ∧
      ∀ a ∈ check_dd80a416f643_9.actions, e.applicable a = .no ∨ documented check_dd80a416f643_9 e a = true :=
  complete_iff check_dd80a416f643_9 e
set_option maxRecDepth 4096 in
example : tests check_dd80a416f643_9 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《黄南藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443e159a06ec5
原文节选
第二十一条（节选）　自治州、县（市）人民政府应当结合热贡文化和旅游节、藏戏展演周、热贡唐卡绘制大赛、安多民歌大赛、同仁保安花儿会、隆务清真美食节、河南那达慕、泽库县游牧民俗文化旅游节、“五彩神箭”国际民族传统射箭邀请赛暨达顿文化活动等文化和旅游节庆及赛事活动，组织开展非物质文化遗产代表性项目的宣传、展示和表演等活动。
同一义务下的连续要求记录
-/
def check_dd80a416f643_21 : Rule :=
  ⟨"自治州、县（市）人民政府", ["结合热贡文化和旅游节、藏戏展演周、热贡唐卡绘制大赛、安多民歌大赛、同仁保安花儿会、隆务清真美食节、河南那达慕、泽库县游牧民俗文化旅游节、“五彩神箭”国际民族传统射箭邀请赛暨达顿文化活动等文化和旅游节庆及赛事活动", "组织开展非物质文化遗产代表性项目的宣传、展示和表演等活动"]⟩
theorem rule_dd80a416f643_21 (e : Evidence) :
    complete check_dd80a416f643_21 e = true ↔ e.sameCase = true ∧ e.context check_dd80a416f643_21.subject = .yes ∧
      (∃ a ∈ check_dd80a416f643_21.actions, documented check_dd80a416f643_21 e a = true) ∧
      ∀ a ∈ check_dd80a416f643_21.actions, e.applicable a = .no ∨ documented check_dd80a416f643_21 e a = true :=
  complete_iff check_dd80a416f643_21 e
set_option maxRecDepth 4096 in
example : tests check_dd80a416f643_21 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《黄南藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443e159a06ec5
原文节选
第三十二条（节选）　自治州、县（市）人大常委会和乡（镇）人大主席团应当通过听取和审议专项工作报告、组织执法检查等方式，加强对非物质文化遗产保护工作的监督。
同一义务下的连续要求记录
-/
def check_dd80a416f643_32 : Rule :=
  ⟨"自治州、县（市）人大常委会和乡（镇）人大主席团", ["通过听取和审议专项工作报告、组织执法检查等方式", "加强对非物质文化遗产保护工作的监督"]⟩
theorem rule_dd80a416f643_32 (e : Evidence) :
    complete check_dd80a416f643_32 e = true ↔ e.sameCase = true ∧ e.context check_dd80a416f643_32.subject = .yes ∧
      (∃ a ∈ check_dd80a416f643_32.actions, documented check_dd80a416f643_32 e a = true) ∧
      ∀ a ∈ check_dd80a416f643_32.actions, e.applicable a = .no ∨ documented check_dd80a416f643_32 e a = true :=
  complete_iff check_dd80a416f643_32 e
set_option maxRecDepth 4096 in
example : tests check_dd80a416f643_32 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《黄南藏族自治州黄河支流保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2693382e2b89
原文节选
第十二条（节选）　自治州、县（市）人民政府应当全面实行水资源刚性约束制度，统筹黄河支流地表水与地下水、天然水与再生水、当地水与外调水、常规水与非常规水的保护利用，优化水资源配置格局，提升配置效率。
同一义务下的连续要求记录
-/
def check_9b4c7cf3796f_12 : Rule :=
  ⟨"自治州、县（市）人民政府", ["全面实行水资源刚性约束制度", "统筹黄河支流地表水与地下水、天然水与再生水、当地水与外调水、常规水与非常规水的保护利用", "优化水资源配置格局", "提升配置效率"]⟩
theorem rule_9b4c7cf3796f_12 (e : Evidence) :
    complete check_9b4c7cf3796f_12 e = true ↔ e.sameCase = true ∧ e.context check_9b4c7cf3796f_12.subject = .yes ∧
      (∃ a ∈ check_9b4c7cf3796f_12.actions, documented check_9b4c7cf3796f_12 e a = true) ∧
      ∀ a ∈ check_9b4c7cf3796f_12.actions, e.applicable a = .no ∨ documented check_9b4c7cf3796f_12 e a = true :=
  complete_iff check_9b4c7cf3796f_12 e
set_option maxRecDepth 4096 in
example : tests check_9b4c7cf3796f_12 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《黄南藏族自治州黄河支流保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2693382e2b89
原文节选
第十四条（节选）　自治州、县（市）人民政府应当加强黄河支流水源涵养区的保护，加大对黄河支流源头、水源涵养区的雪山冰川、高原冻土、高寒草甸、草原、林地、湿地、荒漠、泉域等的保护力度。
同一义务下的连续要求记录
-/
def check_9b4c7cf3796f_14 : Rule :=
  ⟨"自治州、县（市）人民政府", ["加强黄河支流水源涵养区的保护", "加大对黄河支流源头、水源涵养区的雪山冰川、高原冻土、高寒草甸、草原、林地、湿地、荒漠、泉域等的保护力度"]⟩
theorem rule_9b4c7cf3796f_14 (e : Evidence) :
    complete check_9b4c7cf3796f_14 e = true ↔ e.sameCase = true ∧ e.context check_9b4c7cf3796f_14.subject = .yes ∧
      (∃ a ∈ check_9b4c7cf3796f_14.actions, documented check_9b4c7cf3796f_14 e a = true) ∧
      ∀ a ∈ check_9b4c7cf3796f_14.actions, e.applicable a = .no ∨ documented check_9b4c7cf3796f_14 e a = true :=
  complete_iff check_9b4c7cf3796f_14 e
set_option maxRecDepth 4096 in
example : tests check_9b4c7cf3796f_14 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《黄南藏族自治州黄河支流保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2693382e2b89
原文节选
第二十二条（节选）　自治州、县（市）人民政府应当加大黄河支流生态环境保护和综合治理力度，推动水土流失综合治理，规范水土保持区域的林木采伐及抚育更新。
同一义务下的连续要求记录
-/
def check_9b4c7cf3796f_22 : Rule :=
  ⟨"自治州、县（市）人民政府", ["加大黄河支流生态环境保护和综合治理力度", "推动水土流失综合治理", "规范水土保持区域的林木采伐及抚育更新"]⟩
theorem rule_9b4c7cf3796f_22 (e : Evidence) :
    complete check_9b4c7cf3796f_22 e = true ↔ e.sameCase = true ∧ e.context check_9b4c7cf3796f_22.subject = .yes ∧
      (∃ a ∈ check_9b4c7cf3796f_22.actions, documented check_9b4c7cf3796f_22 e a = true) ∧
      ∀ a ∈ check_9b4c7cf3796f_22.actions, e.applicable a = .no ∨ documented check_9b4c7cf3796f_22 e a = true :=
  complete_iff check_9b4c7cf3796f_22 e
set_option maxRecDepth 4096 in
example : tests check_9b4c7cf3796f_22 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《黄南藏族自治州黄河支流保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2693382e2b89
原文节选
第二十六条（节选）　自治州、县（市）人民政府应当加强对黄河支流同仁金黄果、尖扎花椒、泽库牦牛、河南河曲马、雪多牦牛、苏呼欧拉羊等地理标志产品的保护，促进农畜产品标准化生产基地及绿色有机农畜产品输出地先行示范州建设。
同一义务下的连续要求记录
-/
def check_9b4c7cf3796f_26 : Rule :=
  ⟨"自治州、县（市）人民政府", ["加强对黄河支流同仁金黄果、尖扎花椒、泽库牦牛、河南河曲马、雪多牦牛、苏呼欧拉羊等地理标志产品的保护", "促进农畜产品标准化生产基地及绿色有机农畜产品输出地先行示范州建设"]⟩
theorem rule_9b4c7cf3796f_26 (e : Evidence) :
    complete check_9b4c7cf3796f_26 e = true ↔ e.sameCase = true ∧ e.context check_9b4c7cf3796f_26.subject = .yes ∧
      (∃ a ∈ check_9b4c7cf3796f_26.actions, documented check_9b4c7cf3796f_26 e a = true) ∧
      ∀ a ∈ check_9b4c7cf3796f_26.actions, e.applicable a = .no ∨ documented check_9b4c7cf3796f_26 e a = true :=
  complete_iff check_9b4c7cf3796f_26 e
set_option maxRecDepth 4096 in
example : tests check_9b4c7cf3796f_26 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《黄南藏族自治州黄河支流保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2693382e2b89
原文节选
第二十七条（节选）　自治州、县（市）人民政府应当推动黄河支流水利工程高质量发展，发挥水利工程发电、灌溉、防洪、生态等综合效益，实现黄河支流水利工程运行与生态环境保护的动态协同。
同一义务下的连续要求记录
-/
def check_9b4c7cf3796f_27 : Rule :=
  ⟨"自治州、县（市）人民政府", ["推动黄河支流水利工程高质量发展", "发挥水利工程发电、灌溉、防洪、生态等综合效益", "实现黄河支流水利工程运行与生态环境保护的动态协同"]⟩
theorem rule_9b4c7cf3796f_27 (e : Evidence) :
    complete check_9b4c7cf3796f_27 e = true ↔ e.sameCase = true ∧ e.context check_9b4c7cf3796f_27.subject = .yes ∧
      (∃ a ∈ check_9b4c7cf3796f_27.actions, documented check_9b4c7cf3796f_27 e a = true) ∧
      ∀ a ∈ check_9b4c7cf3796f_27.actions, e.applicable a = .no ∨ documented check_9b4c7cf3796f_27 e a = true :=
  complete_iff check_9b4c7cf3796f_27 e
set_option maxRecDepth 4096 in
example : tests check_9b4c7cf3796f_27 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《黄南藏族自治州黄河支流保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2693382e2b89
原文节选
第二十八条（节选）　自治州、县（市）人民政府应当强化农业节水增效、工业节水减排和城镇节水降损措施，鼓励、推广使用先进节水技术，加快形成节水型生产、生活方式，实现黄河支流水资源节约集约利用，推进节水型社会建设。
同一义务下的连续要求记录
-/
def check_9b4c7cf3796f_28 : Rule :=
  ⟨"自治州、县（市）人民政府", ["强化农业节水增效、工业节水减排和城镇节水降损措施", "鼓励、推广使用先进节水技术", "加快形成节水型生产、生活方式", "实现黄河支流水资源节约集约利用", "推进节水型社会建设"]⟩
theorem rule_9b4c7cf3796f_28 (e : Evidence) :
    complete check_9b4c7cf3796f_28 e = true ↔ e.sameCase = true ∧ e.context check_9b4c7cf3796f_28.subject = .yes ∧
      (∃ a ∈ check_9b4c7cf3796f_28.actions, documented check_9b4c7cf3796f_28 e a = true) ∧
      ∀ a ∈ check_9b4c7cf3796f_28.actions, e.applicable a = .no ∨ documented check_9b4c7cf3796f_28 e a = true :=
  complete_iff check_9b4c7cf3796f_28 e
set_option maxRecDepth 4096 in
example : tests check_9b4c7cf3796f_28 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《黄南藏族自治州黄河支流保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2693382e2b89
原文节选
第二十九条（节选）　自治州、县（市）人民政府应当组织林业和草原、科学技术、生态环境、水利、农牧等部门，开展黄河支流生态修复、污染治理等实用性、先进性技术研究，推广适用性技术成果。
同一义务下的连续要求记录
-/
def check_9b4c7cf3796f_29 : Rule :=
  ⟨"自治州、县（市）人民政府", ["组织林业和草原、科学技术、生态环境、水利、农牧等部门", "开展黄河支流生态修复、污染治理等实用性、先进性技术研究", "推广适用性技术成果"]⟩
theorem rule_9b4c7cf3796f_29 (e : Evidence) :
    complete check_9b4c7cf3796f_29 e = true ↔ e.sameCase = true ∧ e.context check_9b4c7cf3796f_29.subject = .yes ∧
      (∃ a ∈ check_9b4c7cf3796f_29.actions, documented check_9b4c7cf3796f_29 e a = true) ∧
      ∀ a ∈ check_9b4c7cf3796f_29.actions, e.applicable a = .no ∨ documented check_9b4c7cf3796f_29 e a = true :=
  complete_iff check_9b4c7cf3796f_29 e
set_option maxRecDepth 4096 in
example : tests check_9b4c7cf3796f_29 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《黄南藏族自治州黄河支流保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2693382e2b89
原文节选
第三十二条（节选）　自治州、县（市）人民政府应当根据黄河支流及其流域特点，科学规划乡村布局，统筹生态保护与乡村发展，建设生态宜居和美乡村。
同一义务下的连续要求记录
-/
def check_9b4c7cf3796f_32 : Rule :=
  ⟨"自治州、县（市）人民政府", ["根据黄河支流及其流域特点", "科学规划乡村布局", "统筹生态保护与乡村发展", "建设生态宜居和美乡村"]⟩
theorem rule_9b4c7cf3796f_32 (e : Evidence) :
    complete check_9b4c7cf3796f_32 e = true ↔ e.sameCase = true ∧ e.context check_9b4c7cf3796f_32.subject = .yes ∧
      (∃ a ∈ check_9b4c7cf3796f_32.actions, documented check_9b4c7cf3796f_32 e a = true) ∧
      ∀ a ∈ check_9b4c7cf3796f_32.actions, e.applicable a = .no ∨ documented check_9b4c7cf3796f_32 e a = true :=
  complete_iff check_9b4c7cf3796f_32 e
set_option maxRecDepth 4096 in
example : tests check_9b4c7cf3796f_32 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
