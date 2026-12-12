import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《济宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac59e0f62ab9
原文节选
第二十三条（节选）　公民正在受到犬只的人身侵害时，可以采取必要的防卫措施。
条件许可行为
-/
def check_1d38b14489e8_23 : Rule := ⟨.may, some "公民正在受到犬只的人身侵害时", none, "采取必要的防卫措施"⟩
theorem rule_1d38b14489e8_23 (x : Request) :
    basis check_1d38b14489e8_23 x = .allowed ↔ established check_1d38b14489e8_23 x :=
  basis_iff check_1d38b14489e8_23 x
example : tests check_1d38b14489e8_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济宁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24c82ee73ebb
原文节选
第二十四条（节选）　县（市、区）人民政府可以依法将农村生活污水治理设施交由符合条件的市场主体进行建设、运行、维护。
主体许可行为
-/
def check_83908b107ac3_24 : Rule := ⟨.may, none, some "县（市、区）人民政府", "依法将农村生活污水治理设施交由符合条件的市场主体进行建设、运行、维护"⟩
theorem rule_83908b107ac3_24 (x : Request) :
    basis check_83908b107ac3_24 x = .allowed ↔ established check_83908b107ac3_24 x :=
  basis_iff check_83908b107ac3_24 x
example : tests check_83908b107ac3_24 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济宁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c641090710
原文节选
第六十条（节选）　有关的专门委员会、常务委员会工作机构可以组织对有关地方性法规或者地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_0d01e7fd8e81_60 : Rule := ⟨.may, none, some "有关的专门委员会、常务委员会工作机构", "组织对有关地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_0d01e7fd8e81_60 (x : Request) :
    basis check_0d01e7fd8e81_60 x = .allowed ↔ established check_0d01e7fd8e81_60 x :=
  basis_iff check_0d01e7fd8e81_60 x
example : tests check_0d01e7fd8e81_60 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文节选
第三十三条（节选）　非机动车驾驶人拒绝接受罚款处罚的，可以扣留其非机动车。
条件许可行为
-/
def check_4142b0dcd456_33 : Rule := ⟨.may, some "非机动车驾驶人拒绝接受罚款处罚的", none, "扣留其非机动车"⟩
theorem rule_4142b0dcd456_33 (x : Request) :
    basis check_4142b0dcd456_33 x = .allowed ↔ established check_4142b0dcd456_33 x :=
  basis_iff check_4142b0dcd456_33 x
example : tests check_4142b0dcd456_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济宁市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ef83de5f67
原文节选
第二十六条（节选）　市、县（市、区）人民政府可以利用革命文物建立爱国主义教育基地、党史教育基地。
主体许可行为
-/
def check_7ab21dc29727_26 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", "利用革命文物建立爱国主义教育基地、党史教育基地"⟩
theorem rule_7ab21dc29727_26 (x : Request) :
    basis check_7ab21dc29727_26 x = .allowed ↔ established check_7ab21dc29727_26 x :=
  basis_iff check_7ab21dc29727_26 x
example : tests check_7ab21dc29727_26 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济宁市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814ea82558d
原文节选
第六十八条（节选）　公民、法人和其他组织有权要求采集、使用其信息的单位和个人更正、删除与其相关的不实信息。
主体权利行使
-/
def check_9749cb09df81_68 : Rule := ⟨.right, none, some "公民、法人和其他组织", "要求采集、使用其信息的单位和个人更正、删除与其相关的不实信息"⟩
theorem rule_9749cb09df81_68 (x : Request) :
    basis check_9749cb09df81_68 x = .entitled ↔ established check_9749cb09df81_68 x :=
  basis_iff check_9749cb09df81_68 x
example : tests check_9749cb09df81_68 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济宁市泗河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023e67fca6854
原文节选
第三十四条（节选）　泗河水资源不能满足正常供水时，市人民政府城乡水务部门可以调整年度水量分配方案；
条件许可行为
-/
def check_e4bb4907277a_34 : Rule := ⟨.may, some "泗河水资源不能满足正常供水时", some "市人民政府城乡水务部门", "调整年度水量分配方案"⟩
theorem rule_e4bb4907277a_34 (x : Request) :
    basis check_e4bb4907277a_34 x = .allowed ↔ established check_e4bb4907277a_34 x :=
  basis_iff check_e4bb4907277a_34 x
example : tests check_e4bb4907277a_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f795ed435dd4
原文节选
第三十四条（节选）　负有消防安全监督管理职责的部门可以通过智慧消防系统对日常防火检查、消防控制室值班、消防设施维护保养检测、消防设施运行、预案制定及演练等情况开展非现场检查。
主体许可行为
-/
def check_63a70e1be7d2_34 : Rule := ⟨.may, none, some "负有消防安全监督管理职责的部门", "通过智慧消防系统对日常防火检查、消防控制室值班、消防设施维护保养检测、消防设施运行、预案制定及演练等情况开展非现场检查"⟩
theorem rule_63a70e1be7d2_34 (x : Request) :
    basis check_63a70e1be7d2_34 x = .allowed ↔ established check_63a70e1be7d2_34 x :=
  basis_iff check_63a70e1be7d2_34 x
example : tests check_63a70e1be7d2_34 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济宁市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35777f6709e2
原文节选
第二十九条（节选）　致使国家利益或者社会公共利益受到侵害的，人民检察院可以依法提起公益诉讼。
条件许可行为
-/
def check_868d250f2187_29 : Rule := ⟨.may, some "致使国家利益或者社会公共利益受到侵害的", some "人民检察院", "依法提起公益诉讼"⟩
theorem rule_868d250f2187_29 (x : Request) :
    basis check_868d250f2187_29 x = .allowed ↔ established check_868d250f2187_29 x :=
  basis_iff check_868d250f2187_29 x
example : tests check_868d250f2187_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济宁市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174422bdb0b00d9
原文节选
第八条（节选）　任何单位和个人有权对违法燃放、经营烟花爆竹的行为进行劝阻和举报。
主体权利行使
-/
def check_99903a929475_8 : Rule := ⟨.right, none, some "任何单位和个人", "对违法燃放、经营烟花爆竹的行为进行劝阻和举报"⟩
theorem rule_99903a929475_8 (x : Request) :
    basis check_99903a929475_8 x = .entitled ↔ established check_99903a929475_8 x :=
  basis_iff check_99903a929475_8 x
example : tests check_99903a929475_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
