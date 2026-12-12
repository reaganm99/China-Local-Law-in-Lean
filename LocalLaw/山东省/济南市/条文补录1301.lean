import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文节选
第三十条（节选）　职工代表依法行使职权，任何组织和个人不得限制、阻挠和打击报复。
直接禁止行为
-/
def check_441b8cf717e2_30 : Rule := ⟨.direct, "职工代表依法行使职权，任何组织和个人", "", "限制、阻挠和打击报复"⟩
theorem rule_441b8cf717e2_30 (e : Evidence) :
    review check_441b8cf717e2_30 e = .conflict ↔ conflictFacts check_441b8cf717e2_30 e :=
  conflict_iff check_441b8cf717e2_30 e
example : tests check_441b8cf717e2_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第九条（节选）　禁止任何单位和个人干预市场主体依法享有的自主经营权。
直接禁止行为
-/
def check_3f81740941e3_9 : Rule := ⟨.direct, "", "", "任何单位和个人干预市场主体依法享有的自主经营权"⟩
theorem rule_3f81740941e3_9 (e : Evidence) :
    review check_3f81740941e3_9 e = .conflict ↔ conflictFacts check_3f81740941e3_9 e :=
  conflict_iff check_3f81740941e3_9 e
example : tests check_3f81740941e3_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第十一条（节选）　市、区县人民政府不得对市场主体跨区域经营、迁移设置不合理条件。
直接禁止行为
-/
def check_3f81740941e3_11 : Rule := ⟨.direct, "市、区县人民政府", "", "对市场主体跨区域经营、迁移设置不合理条件"⟩
theorem rule_3f81740941e3_11 (e : Evidence) :
    review check_3f81740941e3_11 e = .conflict ↔ conflictFacts check_3f81740941e3_11 e :=
  conflict_iff check_3f81740941e3_11 e
example : tests check_3f81740941e3_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第二十七条（节选）　清单之外，不得违法设定或者以备案、登记、注册、目录、规划、年检、年报、监制、认定、认证、审定以及其他任何形式变相设定或者实施行政许可。
直接禁止行为
-/
def check_3f81740941e3_27 : Rule := ⟨.direct, "清单之外，", "", "违法设定或者以备案、登记、注册、目录、规划、年检、年报、监制、认定、认证、审定以及其他任何形式变相设定或者实施行政许可"⟩
theorem rule_3f81740941e3_27 (e : Evidence) :
    review check_3f81740941e3_27 e = .conflict ↔ conflictFacts check_3f81740941e3_27 e :=
  conflict_iff check_3f81740941e3_27 e
example : tests check_3f81740941e3_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第二十九条（节选）　清单之外，政府部门、公用企事业单位和服务机构不得索要证明。
直接禁止行为
-/
def check_3f81740941e3_29 : Rule := ⟨.direct, "清单之外，政府部门、公用企事业单位和服务机构", "", "索要证明"⟩
theorem rule_3f81740941e3_29 (e : Evidence) :
    review check_3f81740941e3_29 e = .conflict ↔ conflictFacts check_3f81740941e3_29 e :=
  conflict_iff check_3f81740941e3_29 e
example : tests check_3f81740941e3_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市保障残疾人合法权益的若干规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4efb6fc7b07
原文节选
第十八条（节选）　招考国家公务员、招聘事业单位工作人员和招用劳动者，不得歧视残疾人。
直接禁止行为
-/
def check_1f90cda263ef_18 : Rule := ⟨.direct, "招考国家公务员、招聘事业单位工作人员和招用劳动者，", "", "歧视残疾人"⟩
theorem rule_1f90cda263ef_18 (e : Evidence) :
    review check_1f90cda263ef_18 e = .conflict ↔ conflictFacts check_1f90cda263ef_18 e :=
  conflict_iff check_1f90cda263ef_18 e
example : tests check_1f90cda263ef_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市保障老年人合法权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b39cb0a0e
原文节选
第八条（节选）　禁止歧视、侮辱、虐待和遗弃老年人。
直接禁止行为
-/
def check_a7c6648bb08a_8 : Rule := ⟨.direct, "", "", "歧视、侮辱、虐待和遗弃老年人"⟩
theorem rule_a7c6648bb08a_8 (e : Evidence) :
    review check_a7c6648bb08a_8 e = .conflict ↔ conflictFacts check_a7c6648bb08a_8 e :=
  conflict_iff check_a7c6648bb08a_8 e
example : tests check_a7c6648bb08a_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市保障老年人合法权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b39cb0a0e
原文节选
第十条（节选）　赡养人不得强迫老年人迁居条件低劣的房屋。
直接禁止行为
-/
def check_a7c6648bb08a_10 : Rule := ⟨.direct, "赡养人", "", "强迫老年人迁居条件低劣的房屋"⟩
theorem rule_a7c6648bb08a_10 (e : Evidence) :
    review check_a7c6648bb08a_10 e = .conflict ↔ conflictFacts check_a7c6648bb08a_10 e :=
  conflict_iff check_a7c6648bb08a_10 e
example : tests check_a7c6648bb08a_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市保障老年人合法权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b39cb0a0e
原文节选
第十一条（节选）　子女或者其他亲属不得干涉老年人的离婚、再婚及婚后的生活。
直接禁止行为
-/
def check_a7c6648bb08a_11 : Rule := ⟨.direct, "子女或者其他亲属", "", "干涉老年人的离婚、再婚及婚后的生活"⟩
theorem rule_a7c6648bb08a_11 (e : Evidence) :
    review check_a7c6648bb08a_11 e = .conflict ↔ conflictFacts check_a7c6648bb08a_11 e :=
  conflict_iff check_a7c6648bb08a_11 e
example : tests check_a7c6648bb08a_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df937b4303588
原文节选
第二十六条（节选）　不得占用绿化用地和按照规划配建的专用设施用地；
直接禁止行为
-/
def check_097c51d32d21_26 : Rule := ⟨.direct, "", "", "占用绿化用地和按照规划配建的专用设施用地"⟩
theorem rule_097c51d32d21_26 (e : Evidence) :
    review check_097c51d32d21_26 e = .conflict ↔ conflictFacts check_097c51d32d21_26 e :=
  conflict_iff check_097c51d32d21_26 e
example : tests check_097c51d32d21_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市公共场所治安管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285904bc1863
原文节选
第十三条（节选）　未经市公安局和有关部门批准，禁止在空中利用飞行器进行娱乐、宣传、广告等活动。
须事先取得批准
-/
def check_36bd767f9057_13 : Rule := ⟨.prior .approval, "未经市公安局和有关部门批准，", "未经市公安局和有关部门批准", "在空中利用飞行器进行娱乐、宣传、广告等活动"⟩
theorem rule_36bd767f9057_13 (e : Evidence) :
    review check_36bd767f9057_13 e = .conflict ↔ conflictFacts check_36bd767f9057_13 e :=
  conflict_iff check_36bd767f9057_13 e
example : tests check_36bd767f9057_13 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市关于集会游行示威的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4491a234a
原文节选
第三条（节选）　依法举行的集会、游行、示威，任何人不得以暴力威胁或者其他非法手段进行扰乱、冲击或破坏。
直接禁止行为
-/
def check_e679374f2202_3 : Rule := ⟨.direct, "依法举行的集会、游行、示威，任何人", "", "以暴力威胁或者其他非法手段进行扰乱、冲击或破坏"⟩
theorem rule_e679374f2202_3 (e : Evidence) :
    review check_e679374f2202_3 e = .conflict ↔ conflictFacts check_e679374f2202_3 e :=
  conflict_iff check_e679374f2202_3 e
example : tests check_e679374f2202_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市关于集会游行示威的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4491a234a
原文节选
第十七条（节选）　非经市人民政府批准，不得在泉城路、大纬二路、经二路、历山路、经十路举行集会、游行、示威。
直接禁止行为
-/
def check_e679374f2202_17 : Rule := ⟨.direct, "非经市人民政府批准，", "", "在泉城路、大纬二路、经二路、历山路、经十路举行集会、游行、示威"⟩
theorem rule_e679374f2202_17 (e : Evidence) :
    review check_e679374f2202_17 e = .conflict ↔ conflictFacts check_e679374f2202_17 e :=
  conflict_iff check_e679374f2202_17 e
example : tests check_e679374f2202_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市农村成人教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d476861388
原文节选
第十八条（节选）　农村成人中等专业学校、成人文化技术学校用于教学的校舍、场地不得挪作他用。
直接禁止行为
-/
def check_90ac9de26bfd_18 : Rule := ⟨.direct, "农村成人中等专业学校、成人文化技术学校用于教学的校舍、场地", "", "挪作他用"⟩
theorem rule_90ac9de26bfd_18 (e : Evidence) :
    review check_90ac9de26bfd_18 e = .conflict ↔ conflictFacts check_90ac9de26bfd_18 e :=
  conflict_iff check_90ac9de26bfd_18 e
example : tests check_90ac9de26bfd_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文节选
第四十二条（节选）　任何单位和个人不得冒用历史文化名城、名镇、名村和历史文化街区称号；
直接禁止行为
-/
def check_bf198918c95b_42 : Rule := ⟨.direct, "任何单位和个人", "", "冒用历史文化名城、名镇、名村和历史文化街区称号"⟩
theorem rule_bf198918c95b_42 (e : Evidence) :
    review check_bf198918c95b_42 e = .conflict ↔ conflictFacts check_bf198918c95b_42 e :=
  conflict_iff check_bf198918c95b_42 e
example : tests check_bf198918c95b_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市名泉保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a917c26c20
原文节选
第二十六条（节选）　在重点渗漏带保护范围内，禁止新建、扩建、改建影响地表水渗漏的建设项目。
直接禁止行为
-/
def check_c423a8a4710f_26 : Rule := ⟨.direct, "在重点渗漏带保护范围内，", "", "新建、扩建、改建影响地表水渗漏的建设项目"⟩
theorem rule_c423a8a4710f_26 (e : Evidence) :
    review check_c423a8a4710f_26 e = .conflict ↔ conflictFacts check_c423a8a4710f_26 e :=
  conflict_iff check_c423a8a4710f_26 e
example : tests check_c423a8a4710f_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市名泉保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a917c26c20
原文节选
第二十九条（节选）　禁止建设有碍名泉风貌的建（构）筑物。
直接禁止行为
-/
def check_c423a8a4710f_29 : Rule := ⟨.direct, "", "", "建设有碍名泉风貌的建（构）筑物"⟩
theorem rule_c423a8a4710f_29 (e : Evidence) :
    review check_c423a8a4710f_29 e = .conflict ↔ conflictFacts check_c423a8a4710f_29 e :=
  conflict_iff check_c423a8a4710f_29 e
example : tests check_c423a8a4710f_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市名泉保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a917c26c20
原文节选
第三十条（节选）　在七十二名泉泉池周围二十米以内，禁止新建、扩建任何与名泉保护无关的建（构）筑物；
直接禁止行为
-/
def check_c423a8a4710f_30 : Rule := ⟨.direct, "在七十二名泉泉池周围二十米以内，", "", "新建、扩建任何与名泉保护无关的建（构）筑物"⟩
theorem rule_c423a8a4710f_30 (e : Evidence) :
    review check_c423a8a4710f_30 e = .conflict ↔ conflictFacts check_c423a8a4710f_30 e :=
  conflict_iff check_c423a8a4710f_30 e
example : tests check_c423a8a4710f_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849c10808b1
原文节选
第八条（节选）　不得仅用专名作地名或在同一地名中使用两个通名。
直接禁止行为
-/
def check_d29f06259dff_8 : Rule := ⟨.direct, "", "", "仅用专名作地名或在同一地名中使用两个通名"⟩
theorem rule_d29f06259dff_8 (e : Evidence) :
    review check_d29f06259dff_8 e = .conflict ↔ conflictFacts check_d29f06259dff_8 e :=
  conflict_iff check_d29f06259dff_8 e
example : tests check_d29f06259dff_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第四十条（节选）　国土资源主管部门在签订国有土地使用权出让合同时，不得变更城乡规划主管部门提供的规划条件；
直接禁止行为
-/
def check_e171b07aa5df_40 : Rule := ⟨.direct, "国土资源主管部门在签订国有土地使用权出让合同时，", "", "变更城乡规划主管部门提供的规划条件"⟩
theorem rule_e171b07aa5df_40 (e : Evidence) :
    review check_e171b07aa5df_40 e = .conflict ↔ conflictFacts check_e171b07aa5df_40 e :=
  conflict_iff check_e171b07aa5df_40 e
example : tests check_e171b07aa5df_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第四十六条（节选）　使用农村集体土地进行乡镇企业、新型农村社区、乡村公共设施和公益事业建设以及农村村民住宅建设，不得占用农用地；
直接禁止行为
-/
def check_e171b07aa5df_46 : Rule := ⟨.direct, "使用农村集体土地进行乡镇企业、新型农村社区、乡村公共设施和公益事业建设以及农村村民住宅建设，", "", "占用农用地"⟩
theorem rule_e171b07aa5df_46 (e : Evidence) :
    review check_e171b07aa5df_46 e = .conflict ↔ conflictFacts check_e171b07aa5df_46 e :=
  conflict_iff check_e171b07aa5df_46 e
example : tests check_e171b07aa5df_46 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市城市中小学校校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b5ed60a37
原文节选
第四条（节选）　中小学校校舍、场地受国家法律保护，任何单位和个人不得侵占或破坏。
直接禁止行为
-/
def check_321077a1d650_4 : Rule := ⟨.direct, "中小学校校舍、场地受国家法律保护，任何单位和个人", "", "侵占或破坏"⟩
theorem rule_321077a1d650_4 (e : Evidence) :
    review check_321077a1d650_4 e = .conflict ↔ conflictFacts check_321077a1d650_4 e :=
  conflict_iff check_321077a1d650_4 e
example : tests check_321077a1d650_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市城市中小学校校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b5ed60a37
原文节选
第六条（节选）　现有中小学校规划预留地不得擅自改作他用。
擅自行为限制
-/
def check_321077a1d650_6 : Rule := ⟨.unilateral, "现有中小学校规划预留地", "擅自", "改作他用"⟩
theorem rule_321077a1d650_6 (e : Evidence) :
    review check_321077a1d650_6 e = .conflict ↔ conflictFacts check_321077a1d650_6 e :=
  conflict_iff check_321077a1d650_6 e
example : tests check_321077a1d650_6 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市城市中小学校校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b5ed60a37
原文节选
第十一条（节选）　拆迁和重建工作不得影响和中断学校的正常教育教学活动。
直接禁止行为
-/
def check_321077a1d650_11 : Rule := ⟨.direct, "拆迁和重建工作", "", "影响和中断学校的正常教育教学活动"⟩
theorem rule_321077a1d650_11 (e : Evidence) :
    review check_321077a1d650_11 e = .conflict ↔ conflictFacts check_321077a1d650_11 e :=
  conflict_iff check_321077a1d650_11 e
example : tests check_321077a1d650_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市城市中小学校校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b5ed60a37
原文节选
第十三条（节选）　在中小学校正门两侧各十五米的范围内，禁止设置停车场、集贸市场和垃圾台（站）。
直接禁止行为
-/
def check_321077a1d650_13 : Rule := ⟨.direct, "在中小学校正门两侧各十五米的范围内，", "", "设置停车场、集贸市场和垃圾台（站）"⟩
theorem rule_321077a1d650_13 (e : Evidence) :
    review check_321077a1d650_13 e = .conflict ↔ conflictFacts check_321077a1d650_13 e :=
  conflict_iff check_321077a1d650_13 e
example : tests check_321077a1d650_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市城市中小学校校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b5ed60a37
原文节选
第十五条（节选）　在中小学校现有用地内，不得兴建与教育无关的建筑物、构筑物和其他设施；
直接禁止行为
-/
def check_321077a1d650_15 : Rule := ⟨.direct, "在中小学校现有用地内，", "", "兴建与教育无关的建筑物、构筑物和其他设施"⟩
theorem rule_321077a1d650_15 (e : Evidence) :
    review check_321077a1d650_15 e = .conflict ↔ conflictFacts check_321077a1d650_15 e :=
  conflict_iff check_321077a1d650_15 e
example : tests check_321077a1d650_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a3a1f34ee3
原文节选
第二十一条（节选）　自建供水设施和二次供水设施，不得擅自与城市公共供水设施连接；
擅自行为限制
-/
def check_9af1d8333214_21 : Rule := ⟨.unilateral, "自建供水设施和二次供水设施，", "擅自", "与城市公共供水设施连接"⟩
theorem rule_9af1d8333214_21 (e : Evidence) :
    review check_9af1d8333214_21 e = .conflict ↔ conflictFacts check_9af1d8333214_21 e :=
  conflict_iff check_9af1d8333214_21 e
example : tests check_9af1d8333214_21 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a3a1f34ee3
原文节选
第二十三条（节选）　保护区内禁止设置排污口等污染水质的行为。
直接禁止行为
-/
def check_9af1d8333214_23 : Rule := ⟨.direct, "保护区内", "", "设置排污口等污染水质的行为"⟩
theorem rule_9af1d8333214_23 (e : Evidence) :
    review check_9af1d8333214_23 e = .conflict ↔ conflictFacts check_9af1d8333214_23 e :=
  conflict_iff check_9af1d8333214_23 e
example : tests check_9af1d8333214_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a3a1f34ee3
原文节选
第四十三条（节选）　物业服务企业或者其他负有管理职责的单位，不得以用户欠交物业管理费用或者其他原因中止对用户的供水。
直接禁止行为
-/
def check_9af1d8333214_43 : Rule := ⟨.direct, "物业服务企业或者其他负有管理职责的单位，", "", "以用户欠交物业管理费用或者其他原因中止对用户的供水"⟩
theorem rule_9af1d8333214_43 (e : Evidence) :
    review check_9af1d8333214_43 e = .conflict ↔ conflictFacts check_9af1d8333214_43 e :=
  conflict_iff check_9af1d8333214_43 e
example : tests check_9af1d8333214_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2431a3212
原文节选
第十八条（节选）　任何单位和个人不得擅自占用城市公共交通设施用地或者改变其用途；
擅自行为限制
-/
def check_480ef3e46de0_18 : Rule := ⟨.unilateral, "任何单位和个人", "擅自", "占用城市公共交通设施用地或者改变其用途"⟩
theorem rule_480ef3e46de0_18 (e : Evidence) :
    review check_480ef3e46de0_18 e = .conflict ↔ conflictFacts check_480ef3e46de0_18 e :=
  conflict_iff check_480ef3e46de0_18 e
example : tests check_480ef3e46de0_18 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022a4d30a542c
原文节选
第二十条（节选）　在临街建筑物的阳台外、门窗外不得堆放、吊挂杂物和晾晒衣物、被褥等有碍市容的物品。
直接禁止行为
-/
def check_62465ef20e47_20 : Rule := ⟨.direct, "在临街建筑物的阳台外、门窗外", "", "堆放、吊挂杂物和晾晒衣物、被褥等有碍市容的物品"⟩
theorem rule_62465ef20e47_20 (e : Evidence) :
    review check_62465ef20e47_20 e = .conflict ↔ conflictFacts check_62465ef20e47_20 e :=
  conflict_iff check_62465ef20e47_20 e
example : tests check_62465ef20e47_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022a4d30a542c
原文节选
第二十八条（节选）　不得擅自利用城市道路附属设施、桥梁等张贴宣传品、悬挂条幅等。
擅自行为限制
-/
def check_62465ef20e47_28 : Rule := ⟨.unilateral, "", "擅自", "利用城市道路附属设施、桥梁等张贴宣传品、悬挂条幅等"⟩
theorem rule_62465ef20e47_28 (e : Evidence) :
    review check_62465ef20e47_28 e = .conflict ↔ conflictFacts check_62465ef20e47_28 e :=
  conflict_iff check_62465ef20e47_28 e
example : tests check_62465ef20e47_28 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022a4d30a542c
原文节选
第三十一条（节选）　临街经营业户不得超出门窗、墙体外立面摆放物品或者从事经营活动。
直接禁止行为
-/
def check_62465ef20e47_31 : Rule := ⟨.direct, "临街经营业户", "", "超出门窗、墙体外立面摆放物品或者从事经营活动"⟩
theorem rule_62465ef20e47_31 (e : Evidence) :
    review check_62465ef20e47_31 e = .conflict ↔ conflictFacts check_62465ef20e47_31 e :=
  conflict_iff check_62465ef20e47_31 e
example : tests check_62465ef20e47_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022a4d30a542c
原文节选
第三十七条（节选）　灯光不得直射居民户内；
直接禁止行为
-/
def check_62465ef20e47_37 : Rule := ⟨.direct, "灯光", "", "直射居民户内"⟩
theorem rule_62465ef20e47_37 (e : Evidence) :
    review check_62465ef20e47_37 e = .conflict ↔ conflictFacts check_62465ef20e47_37 e :=
  conflict_iff check_62465ef20e47_37 e
example : tests check_62465ef20e47_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022a4d30a542c
原文节选
第四十三条（节选）　居住区内公共娱乐、健身休闲、绿化等场所不得积存垃圾、积留污水、堆放物品和违章搭建。
直接禁止行为
-/
def check_62465ef20e47_43 : Rule := ⟨.direct, "居住区内公共娱乐、健身休闲、绿化等场所", "", "积存垃圾、积留污水、堆放物品和违章搭建"⟩
theorem rule_62465ef20e47_43 (e : Evidence) :
    review check_62465ef20e47_43 e = .conflict ↔ conflictFacts check_62465ef20e47_43 e :=
  conflict_iff check_62465ef20e47_43 e
example : tests check_62465ef20e47_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022a4d30a542c
原文节选
第四十五条（节选）　禁止居住区内饲养家禽家畜；
直接禁止行为
-/
def check_62465ef20e47_45 : Rule := ⟨.direct, "", "", "居住区内饲养家禽家畜"⟩
theorem rule_62465ef20e47_45 (e : Evidence) :
    review check_62465ef20e47_45 e = .conflict ↔ conflictFacts check_62465ef20e47_45 e :=
  conflict_iff check_62465ef20e47_45 e
example : tests check_62465ef20e47_45 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ead511a3
原文节选
第十三条（节选）　在城市供热主管网到达的地区，不得新建分散供热燃煤锅炉；
直接禁止行为
-/
def check_85792f03d51e_13 : Rule := ⟨.direct, "在城市供热主管网到达的地区，", "", "新建分散供热燃煤锅炉"⟩
theorem rule_85792f03d51e_13 (e : Evidence) :
    review check_85792f03d51e_13 e = .conflict ↔ conflictFacts check_85792f03d51e_13 e :=
  conflict_iff check_85792f03d51e_13 e
example : tests check_85792f03d51e_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ead511a3
原文节选
第二十条（节选）　供热单位未经供热主管部门同意，不得全部或部分停止或终止城市集中供热的生产经营。
须事先取得同意
-/
def check_85792f03d51e_20 : Rule := ⟨.prior .consent, "供热单位未经供热主管部门同意，", "未经供热主管部门同意", "全部或部分停止或终止城市集中供热的生产经营"⟩
theorem rule_85792f03d51e_20 (e : Evidence) :
    review check_85792f03d51e_20 e = .conflict ↔ conflictFacts check_85792f03d51e_20 e :=
  conflict_iff check_85792f03d51e_20 e
example : tests check_85792f03d51e_20 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a5c3b74ef7
原文节选
第三十八条（节选）　在市人民政府划定的高污染燃料禁燃区内禁止新建、扩建燃用高污染燃料的设施。
直接禁止行为
-/
def check_c779bbecc27a_38 : Rule := ⟨.direct, "在市人民政府划定的高污染燃料禁燃区内", "", "新建、扩建燃用高污染燃料的设施"⟩
theorem rule_c779bbecc27a_38 (e : Evidence) :
    review check_c779bbecc27a_38 e = .conflict ↔ conflictFacts check_c779bbecc27a_38 e :=
  conflict_iff check_c779bbecc27a_38 e
example : tests check_c779bbecc27a_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a5c3b74ef7
原文节选
第三十九条（节选）　在本市行政区域内禁止新建、扩建不符合国家和省产业政策以及其他严重污染环境的生产项目。
直接禁止行为
-/
def check_c779bbecc27a_39 : Rule := ⟨.direct, "在本市行政区域内", "", "新建、扩建不符合国家和省产业政策以及其他严重污染环境的生产项目"⟩
theorem rule_c779bbecc27a_39 (e : Evidence) :
    review check_c779bbecc27a_39 e = .conflict ↔ conflictFacts check_c779bbecc27a_39 e :=
  conflict_iff check_c779bbecc27a_39 e
example : tests check_c779bbecc27a_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6bab425de
原文节选
第二十五条（节选）　禁止对妇女实施任何形式的家庭暴力。
直接禁止行为
-/
def check_579dbfe4c4c3_25 : Rule := ⟨.direct, "", "", "对妇女实施任何形式的家庭暴力"⟩
theorem rule_579dbfe4c4c3_25 (e : Evidence) :
    review check_579dbfe4c4c3_25 e = .conflict ↔ conflictFacts check_579dbfe4c4c3_25 e :=
  conflict_iff check_579dbfe4c4c3_25 e
example : tests check_579dbfe4c4c3_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市山体保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af2d96de6
原文节选
第二十四条（节选）　在山体修复过程中，禁止对修复治理区域周边的生态环境造成新的破坏。
直接禁止行为
-/
def check_f1add642c296_24 : Rule := ⟨.direct, "在山体修复过程中，", "", "对修复治理区域周边的生态环境造成新的破坏"⟩
theorem rule_f1add642c296_24 (e : Evidence) :
    review check_f1add642c296_24 e = .conflict ↔ conflictFacts check_f1add642c296_24 e :=
  conflict_iff check_f1add642c296_24 e
example : tests check_f1add642c296_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb12472aa2
原文节选
第三十六条（节选）　任何组织和个人不得侵占、挪用、任意调拨工会财产、经费和各级人民政府、单位拨给工会使用的不动产；
直接禁止行为
-/
def check_8565113714bb_36 : Rule := ⟨.direct, "任何组织和个人", "", "侵占、挪用、任意调拨工会财产、经费和各级人民政府、单位拨给工会使用的不动产"⟩
theorem rule_8565113714bb_36 (e : Evidence) :
    review check_8565113714bb_36 e = .conflict ↔ conflictFacts check_8565113714bb_36 e :=
  conflict_iff check_8565113714bb_36 e
example : tests check_8565113714bb_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第五十五条（节选）　在雨水、污水分流排放的区域，不得将污水管网与雨水管网相互混接。
直接禁止行为
-/
def check_1d68ba7b3e30_55 : Rule := ⟨.direct, "在雨水、污水分流排放的区域，", "", "将污水管网与雨水管网相互混接"⟩
theorem rule_1d68ba7b3e30_55 (e : Evidence) :
    review check_1d68ba7b3e30_55 e = .conflict ↔ conflictFacts check_1d68ba7b3e30_55 e :=
  conflict_iff check_1d68ba7b3e30_55 e
example : tests check_1d68ba7b3e30_55 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第六十三条（节选）　城市强渗漏带范围内的城区河道，禁止采取防渗措施。
直接禁止行为
-/
def check_1d68ba7b3e30_63 : Rule := ⟨.direct, "城市强渗漏带范围内的城区河道，", "", "采取防渗措施"⟩
theorem rule_1d68ba7b3e30_63 (e : Evidence) :
    review check_1d68ba7b3e30_63 e = .conflict ↔ conflictFacts check_1d68ba7b3e30_63 e :=
  conflict_iff check_1d68ba7b3e30_63 e
example : tests check_1d68ba7b3e30_63 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8b613d94ad8
原文节选
第十六条（节选）　本市中心城区以及区县城市建成区内禁止设置大型高立柱户外广告。
直接禁止行为
-/
def check_3dd15d4afca7_16 : Rule := ⟨.direct, "本市中心城区以及区县城市建成区内", "", "设置大型高立柱户外广告"⟩
theorem rule_3dd15d4afca7_16 (e : Evidence) :
    review check_3dd15d4afca7_16 e = .conflict ↔ conflictFacts check_3dd15d4afca7_16 e :=
  conflict_iff check_3dd15d4afca7_16 e
example : tests check_3dd15d4afca7_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8b613d94ad8
原文节选
第三十七条（节选）　任何单位和个人不得将公益广告改为商业广告；
直接禁止行为
-/
def check_3dd15d4afca7_37 : Rule := ⟨.direct, "任何单位和个人", "", "将公益广告改为商业广告"⟩
theorem rule_3dd15d4afca7_37 (e : Evidence) :
    review check_3dd15d4afca7_37 e = .conflict ↔ conflictFacts check_3dd15d4afca7_37 e :=
  conflict_iff check_3dd15d4afca7_37 e
example : tests check_3dd15d4afca7_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625a936f082f
原文节选
第十二条（节选）　禁止在机关和医疗卫生、教育机构等企事业单位的办公、生产、教学、服务等公共区域养犬。
直接禁止行为
-/
def check_d8558067ceb3_12 : Rule := ⟨.direct, "", "", "在机关和医疗卫生、教育机构等企事业单位的办公、生产、教学、服务等公共区域养犬"⟩
theorem rule_d8558067ceb3_12 (e : Evidence) :
    review check_d8558067ceb3_12 e = .conflict ↔ conflictFacts check_d8558067ceb3_12 e :=
  conflict_iff check_d8558067ceb3_12 e
example : tests check_d8558067ceb3_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a78a2a4f03
原文节选
第二十六条（节选）　租赁经营者不得出租或者出借超标排放的非道路移动机械。
直接禁止行为
-/
def check_e93ddb2ef599_26 : Rule := ⟨.direct, "租赁经营者", "", "出租或者出借超标排放的非道路移动机械"⟩
theorem rule_e93ddb2ef599_26 (e : Evidence) :
    review check_e93ddb2ef599_26 e = .conflict ↔ conflictFacts check_e93ddb2ef599_26 e :=
  conflict_iff check_e93ddb2ef599_26 e
example : tests check_e93ddb2ef599_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea5a6129d4
原文节选
第十条（节选）　非出纳员不得管理现金。
直接禁止行为
-/
def check_d3bbc6e4d1fc_10 : Rule := ⟨.direct, "非出纳员", "", "管理现金"⟩
theorem rule_d3bbc6e4d1fc_10 (e : Evidence) :
    review check_d3bbc6e4d1fc_10 e = .conflict ↔ conflictFacts check_d3bbc6e4d1fc_10 e :=
  conflict_iff check_d3bbc6e4d1fc_10 e
example : tests check_d3bbc6e4d1fc_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea5a6129d4
原文节选
第二十条（节选）　禁止任何单位和个人挪用、私分、侵吞、哄抢、破坏和非法查封、扣押、冻结、没收村集体所有的资产。
直接禁止行为
-/
def check_d3bbc6e4d1fc_20 : Rule := ⟨.direct, "", "", "任何单位和个人挪用、私分、侵吞、哄抢、破坏和非法查封、扣押、冻结、没收村集体所有的资产"⟩
theorem rule_d3bbc6e4d1fc_20 (e : Evidence) :
    review check_d3bbc6e4d1fc_20 e = .conflict ↔ conflictFacts check_d3bbc6e4d1fc_20 e :=
  conflict_iff check_d3bbc6e4d1fc_20 e
example : tests check_d3bbc6e4d1fc_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市森林资源保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856892015df
原文节选
第十六条（节选）　森林防火戒严期和戒严区内禁止一切野外用火。
直接禁止行为
-/
def check_600cb1eb0c98_16 : Rule := ⟨.direct, "森林防火戒严期和戒严区内", "", "一切野外用火"⟩
theorem rule_600cb1eb0c98_16 (e : Evidence) :
    review check_600cb1eb0c98_16 e = .conflict ↔ conflictFacts check_600cb1eb0c98_16 e :=
  conflict_iff check_600cb1eb0c98_16 e
example : tests check_600cb1eb0c98_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市森林资源保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856892015df
原文节选
第二十一条（节选）　禁止毁林开垦和毁林采石、采砂、取土、建房、修坟墓、采树种以及其他毁林行为。
直接禁止行为
-/
def check_600cb1eb0c98_21 : Rule := ⟨.direct, "", "", "毁林开垦和毁林采石、采砂、取土、建房、修坟墓、采树种以及其他毁林行为"⟩
theorem rule_600cb1eb0c98_21 (e : Evidence) :
    review check_600cb1eb0c98_21 e = .conflict ↔ conflictFacts check_600cb1eb0c98_21 e :=
  conflict_iff check_600cb1eb0c98_21 e
example : tests check_600cb1eb0c98_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02342f6b77467
原文节选
第二十七条（节选）　其他组织和个人不得向社会发布。
直接禁止行为
-/
def check_556720ee47d8_27 : Rule := ⟨.direct, "其他组织和个人", "", "向社会发布"⟩
theorem rule_556720ee47d8_27 (e : Evidence) :
    review check_556720ee47d8_27 e = .conflict ↔ conflictFacts check_556720ee47d8_27 e :=
  conflict_iff check_556720ee47d8_27 e
example : tests check_556720ee47d8_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市水土保持条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163c8bdcdfe6c77
原文节选
第十七条（节选）　在依法划定的泉水直接补给区保护范围内的重点渗漏带，禁止从事与水土保持无关的生产建设活动及其他可能影响补给地下水资源的行为。
直接禁止行为
-/
def check_3c9b7394c1ce_17 : Rule := ⟨.direct, "在依法划定的泉水直接补给区保护范围内的重点渗漏带，", "", "从事与水土保持无关的生产建设活动及其他可能影响补给地下水资源的行为"⟩
theorem rule_3c9b7394c1ce_17 (e : Evidence) :
    review check_3c9b7394c1ce_17 e = .conflict ↔ conflictFacts check_3c9b7394c1ce_17 e :=
  conflict_iff check_3c9b7394c1ce_17 e
example : tests check_3c9b7394c1ce_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市水土保持条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163c8bdcdfe6c77
原文节选
第二十五条（节选）　禁止在二十五度以上陡坡地开垦种植农作物。
直接禁止行为
-/
def check_3c9b7394c1ce_25 : Rule := ⟨.direct, "", "", "在二十五度以上陡坡地开垦种植农作物"⟩
theorem rule_3c9b7394c1ce_25 (e : Evidence) :
    review check_3c9b7394c1ce_25 e = .conflict ↔ conflictFacts check_3c9b7394c1ce_25 e :=
  conflict_iff check_3c9b7394c1ce_25 e
example : tests check_3c9b7394c1ce_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市水土保持管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f227cac580694
原文节选
第十四条（节选）　在地下水资源主要补给区及其保护范围内的强渗透带，严禁从事与水土保持无关的开发建设活动、倾倒填埋垃圾、排放污水及其他可能影响补给地下水资源的行为。
直接禁止行为
-/
def check_6dd2040e348e_14 : Rule := ⟨.direct, "在地下水资源主要补给区及其保护范围内的强渗透带，", "", "从事与水土保持无关的开发建设活动、倾倒填埋垃圾、排放污水及其他可能影响补给地下水资源的行为"⟩
theorem rule_6dd2040e348e_14 (e : Evidence) :
    review check_6dd2040e348e_14 e = .conflict ↔ conflictFacts check_6dd2040e348e_14 e :=
  conflict_iff check_6dd2040e348e_14 e
example : tests check_6dd2040e348e_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a69f636c0d
原文节选
第十四条（节选）　泉水直接补给区的重点渗漏带保护范围内的河道，禁止在河道底部、边坡做防渗处理。
直接禁止行为
-/
def check_6699a2a37f4b_14 : Rule := ⟨.direct, "泉水直接补给区的重点渗漏带保护范围内的河道，", "", "在河道底部、边坡做防渗处理"⟩
theorem rule_6699a2a37f4b_14 (e : Evidence) :
    review check_6699a2a37f4b_14 e = .conflict ↔ conflictFacts check_6699a2a37f4b_14 e :=
  conflict_iff check_6699a2a37f4b_14 e
example : tests check_6699a2a37f4b_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a69f636c0d
原文节选
第二十六条（节选）　禁止在大中型拦河闸坝上下游各一百五十米内进行捕鱼、游泳、装机抽水、停泊船只等行为。
直接禁止行为
-/
def check_6699a2a37f4b_26 : Rule := ⟨.direct, "", "", "在大中型拦河闸坝上下游各一百五十米内进行捕鱼、游泳、装机抽水、停泊船只等行为"⟩
theorem rule_6699a2a37f4b_26 (e : Evidence) :
    review check_6699a2a37f4b_26 e = .conflict ↔ conflictFacts check_6699a2a37f4b_26 e :=
  conflict_iff check_6699a2a37f4b_26 e
example : tests check_6699a2a37f4b_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a69f636c0d
原文节选
第二十七条（节选）　禁止损毁堤防、护岸、闸坝等水工程建筑物和防汛、水文监测测量、河岸地质监测、通信照明、输电线路等设施。
直接禁止行为
-/
def check_6699a2a37f4b_27 : Rule := ⟨.direct, "", "", "损毁堤防、护岸、闸坝等水工程建筑物和防汛、水文监测测量、河岸地质监测、通信照明、输电线路等设施"⟩
theorem rule_6699a2a37f4b_27 (e : Evidence) :
    review check_6699a2a37f4b_27 e = .conflict ↔ conflictFacts check_6699a2a37f4b_27 e :=
  conflict_iff check_6699a2a37f4b_27 e
example : tests check_6699a2a37f4b_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a69f636c0d
原文节选
第二十八条（节选）　禁止非法侵占和违法利用、占用河道水域和岸线、围垦河道、围湖造地、填埋河湖。
直接禁止行为
-/
def check_6699a2a37f4b_28 : Rule := ⟨.direct, "", "", "非法侵占和违法利用、占用河道水域和岸线、围垦河道、围湖造地、填埋河湖"⟩
theorem rule_6699a2a37f4b_28 (e : Evidence) :
    review check_6699a2a37f4b_28 e = .conflict ↔ conflictFacts check_6699a2a37f4b_28 e :=
  conflict_iff check_6699a2a37f4b_28 e
example : tests check_6699a2a37f4b_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a69f636c0d
原文节选
第三十一条（节选）　禁止非管理人员操作或者破坏河道上的涵闸闸门。
直接禁止行为
-/
def check_6699a2a37f4b_31 : Rule := ⟨.direct, "", "", "非管理人员操作或者破坏河道上的涵闸闸门"⟩
theorem rule_6699a2a37f4b_31 (e : Evidence) :
    review check_6699a2a37f4b_31 e = .conflict ↔ conflictFacts check_6699a2a37f4b_31 e :=
  conflict_iff check_6699a2a37f4b_31 e
example : tests check_6699a2a37f4b_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a69f636c0d
原文节选
第三十七条（节选）　禁止河道内使用炸鱼、毒鱼、电鱼等破坏渔业资源和渔业水域生态环境的方法进行捕捞。
直接禁止行为
-/
def check_6699a2a37f4b_37 : Rule := ⟨.direct, "", "", "河道内使用炸鱼、毒鱼、电鱼等破坏渔业资源和渔业水域生态环境的方法进行捕捞"⟩
theorem rule_6699a2a37f4b_37 (e : Evidence) :
    review check_6699a2a37f4b_37 e = .conflict ↔ conflictFacts check_6699a2a37f4b_37 e :=
  conflict_iff check_6699a2a37f4b_37 e
example : tests check_6699a2a37f4b_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858fc21185a
原文节选
第十三条（节选）　烟叶由烟草公司或其委托单位统一收购，其他单位或者个人不得收购烟叶。
直接禁止行为
-/
def check_9a2180065b06_13 : Rule := ⟨.direct, "烟叶由烟草公司或其委托单位统一收购，其他单位或者个人", "", "收购烟叶"⟩
theorem rule_9a2180065b06_13 (e : Evidence) :
    review check_9a2180065b06_13 e = .conflict ↔ conflictFacts check_9a2180065b06_13 e :=
  conflict_iff check_9a2180065b06_13 e
example : tests check_9a2180065b06_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d545ab1448
原文节选
第十三条（节选）　在市政燃气管网规划范围内不得建设瓶组气化站；
直接禁止行为
-/
def check_828f9557fba9_13 : Rule := ⟨.direct, "在市政燃气管网规划范围内", "", "建设瓶组气化站"⟩
theorem rule_828f9557fba9_13 (e : Evidence) :
    review check_828f9557fba9_13 e = .conflict ↔ conflictFacts check_828f9557fba9_13 e :=
  conflict_iff check_828f9557fba9_13 e
example : tests check_828f9557fba9_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文节选
第七十七条（节选）　物业管理区域内停放车辆，不得影响其他车辆和行人的正常通行。
直接禁止行为
-/
def check_6a0924ef5b6d_77 : Rule := ⟨.direct, "物业管理区域内停放车辆，", "", "影响其他车辆和行人的正常通行"⟩
theorem rule_6a0924ef5b6d_77 (e : Evidence) :
    review check_6a0924ef5b6d_77 e = .conflict ↔ conflictFacts check_6a0924ef5b6d_77 e :=
  conflict_iff check_6a0924ef5b6d_77 e
example : tests check_6a0924ef5b6d_77 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文节选
第二十七条（节选）　电力供应企业不得违反国家规定对符合条件申请用电的单位和个人拒绝供电。
直接禁止行为
-/
def check_65a54c721f6f_27 : Rule := ⟨.direct, "电力供应企业", "", "违反国家规定对符合条件申请用电的单位和个人拒绝供电"⟩
theorem rule_65a54c721f6f_27 (e : Evidence) :
    review check_65a54c721f6f_27 e = .conflict ↔ conflictFacts check_65a54c721f6f_27 e :=
  conflict_iff check_65a54c721f6f_27 e
example : tests check_65a54c721f6f_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文节选
第二十九条（节选）　用户投资建设受送电设施，电力供应企业不得指定设计单位、施工单位、设备材料供应单位。
直接禁止行为
-/
def check_65a54c721f6f_29 : Rule := ⟨.direct, "用户投资建设受送电设施，电力供应企业", "", "指定设计单位、施工单位、设备材料供应单位"⟩
theorem rule_65a54c721f6f_29 (e : Evidence) :
    review check_65a54c721f6f_29 e = .conflict ↔ conflictFacts check_65a54c721f6f_29 e :=
  conflict_iff check_65a54c721f6f_29 e
example : tests check_65a54c721f6f_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文节选
第五十二条（节选）　物业服务企业或者其他负有管理职责的单位，不得以用户欠交物业管理费用或者其他原因中止对用户的供电。
直接禁止行为
-/
def check_65a54c721f6f_52 : Rule := ⟨.direct, "物业服务企业或者其他负有管理职责的单位，", "", "以用户欠交物业管理费用或者其他原因中止对用户的供电"⟩
theorem rule_65a54c721f6f_52 (e : Evidence) :
    review check_65a54c721f6f_52 e = .conflict ↔ conflictFacts check_65a54c721f6f_52 e :=
  conflict_iff check_65a54c721f6f_52 e
example : tests check_65a54c721f6f_52 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019513084da4681f
原文节选
第四十一条（节选）　人民调解、行政调解、行政裁决、行政复议、劳动争议仲裁和农村土地承包经营纠纷仲裁，不得向当事人收取费用。
直接禁止行为
-/
def check_dab875d950e5_41 : Rule := ⟨.direct, "人民调解、行政调解、行政裁决、行政复议、劳动争议仲裁和农村土地承包经营纠纷仲裁，", "", "向当事人收取费用"⟩
theorem rule_dab875d950e5_41 (e : Evidence) :
    review check_dab875d950e5_41 e = .conflict ↔ conflictFacts check_dab875d950e5_41 e :=
  conflict_iff check_dab875d950e5_41 e
example : tests check_dab875d950e5_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285827b9177b
原文节选
第二十四条（节选）　科技三项经费专款专用，任何单位和个人不得挪用、克扣、截留。
直接禁止行为
-/
def check_a73b39daba73_24 : Rule := ⟨.direct, "科技三项经费专款专用，任何单位和个人", "", "挪用、克扣、截留"⟩
theorem rule_a73b39daba73_24 (e : Evidence) :
    review check_a73b39daba73_24 e = .conflict ↔ conflictFacts check_a73b39daba73_24 e :=
  conflict_iff check_a73b39daba73_24 e
example : tests check_a73b39daba73_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a3f2d5f242b
原文节选
第三十九条（节选）　行道树下方不得敷设管线。
直接禁止行为
-/
def check_d875caf8823f_39 : Rule := ⟨.direct, "行道树下方", "", "敷设管线"⟩
theorem rule_d875caf8823f_39 (e : Evidence) :
    review check_d875caf8823f_39 e = .conflict ↔ conflictFacts check_d875caf8823f_39 e :=
  conflict_iff check_d875caf8823f_39 e
example : tests check_d875caf8823f_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017586f7774951b6
原文节选
第九条（节选）　节水设施验收不合格的，建设工程不得投入使用。
直接禁止行为
-/
def check_284707f7a9b2_9 : Rule := ⟨.direct, "节水设施验收不合格的，建设工程", "", "投入使用"⟩
theorem rule_284707f7a9b2_9 (e : Evidence) :
    review check_284707f7a9b2_9 e = .conflict ↔ conflictFacts check_284707f7a9b2_9 e :=
  conflict_iff check_284707f7a9b2_9 e
example : tests check_284707f7a9b2_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市行政村档案管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d500e11405
原文节选
第十四条（节选）　利用者不得涂改、污损档案和拆卷、抽页。
直接禁止行为
-/
def check_3e43724c290b_14 : Rule := ⟨.direct, "利用者", "", "涂改、污损档案和拆卷、抽页"⟩
theorem rule_3e43724c290b_14 (e : Evidence) :
    review check_3e43724c290b_14 e = .conflict ↔ conflictFacts check_3e43724c290b_14 e :=
  conflict_iff check_3e43724c290b_14 e
example : tests check_3e43724c290b_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市行政村档案管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d500e11405
原文节选
第十五条（节选）　档案管理人员不得擅自提供和泄露其内容。
擅自行为限制
-/
def check_3e43724c290b_15 : Rule := ⟨.unilateral, "档案管理人员", "擅自", "提供和泄露其内容"⟩
theorem rule_3e43724c290b_15 (e : Evidence) :
    review check_3e43724c290b_15 e = .conflict ↔ conflictFacts check_3e43724c290b_15 e :=
  conflict_iff check_3e43724c290b_15 e
example : tests check_3e43724c290b_15 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文节选
第十一条（节选）　禁止生产、销售未列入国家机动车产品主管部门许可目录的机动车型。
直接禁止行为
-/
def check_4e3e1f2a03cc_11 : Rule := ⟨.direct, "", "", "生产、销售未列入国家机动车产品主管部门许可目录的机动车型"⟩
theorem rule_4e3e1f2a03cc_11 (e : Evidence) :
    review check_4e3e1f2a03cc_11 e = .conflict ↔ conflictFacts check_4e3e1f2a03cc_11 e :=
  conflict_iff check_4e3e1f2a03cc_11 e
example : tests check_4e3e1f2a03cc_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文节选
第十二条（节选）　禁止生产、销售不符合国家标准的电动自行车。
直接禁止行为
-/
def check_4e3e1f2a03cc_12 : Rule := ⟨.direct, "", "", "生产、销售不符合国家标准的电动自行车"⟩
theorem rule_4e3e1f2a03cc_12 (e : Evidence) :
    review check_4e3e1f2a03cc_12 e = .conflict ↔ conflictFacts check_4e3e1f2a03cc_12 e :=
  conflict_iff check_4e3e1f2a03cc_12 e
example : tests check_4e3e1f2a03cc_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文节选
第二十九条（节选）　机动车变更车道不得妨碍其他车辆、行人正常通行；
直接禁止行为
-/
def check_4e3e1f2a03cc_29 : Rule := ⟨.direct, "机动车变更车道", "", "妨碍其他车辆、行人正常通行"⟩
theorem rule_4e3e1f2a03cc_29 (e : Evidence) :
    review check_4e3e1f2a03cc_29 e = .conflict ↔ conflictFacts check_4e3e1f2a03cc_29 e :=
  conflict_iff check_4e3e1f2a03cc_29 e
example : tests check_4e3e1f2a03cc_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市黄河流域水资源节约集约利用规定》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11a84145c09
原文节选
第十三条（节选）　禁止取用深层地下水用于农业灌溉。
直接禁止行为
-/
def check_52433873a7c3_13 : Rule := ⟨.direct, "", "", "取用深层地下水用于农业灌溉"⟩
theorem rule_52433873a7c3_13 (e : Evidence) :
    review check_52433873a7c3_13 e = .conflict ↔ conflictFacts check_52433873a7c3_13 e :=
  conflict_iff check_52433873a7c3_13 e
example : tests check_52433873a7c3_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市黄河流域水资源节约集约利用规定》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11a84145c09
原文节选
第十四条（节选）　禁止生产、销售或者使用国家和省明令淘汰的高耗水工艺、设备和产品。
直接禁止行为
-/
def check_52433873a7c3_14 : Rule := ⟨.direct, "", "", "生产、销售或者使用国家和省明令淘汰的高耗水工艺、设备和产品"⟩
theorem rule_52433873a7c3_14 (e : Evidence) :
    review check_52433873a7c3_14 e = .conflict ↔ conflictFacts check_52433873a7c3_14 e :=
  conflict_iff check_52433873a7c3_14 e
example : tests check_52433873a7c3_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南市黄河流域水资源节约集约利用规定》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11a84145c09
原文节选
第十五条（节选）　超过国家标准的部分不得计入供水定价成本。
直接禁止行为
-/
def check_52433873a7c3_15 : Rule := ⟨.direct, "超过国家标准的部分", "", "计入供水定价成本"⟩
theorem rule_52433873a7c3_15 (e : Evidence) :
    review check_52433873a7c3_15 e = .conflict ↔ conflictFacts check_52433873a7c3_15 e :=
  conflict_iff check_52433873a7c3_15 e
example : tests check_52433873a7c3_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee
原文节选
第十八条（节选）　同业协会和商会的行为不得排斥、限制正当的商业竞争。
直接禁止行为
-/
def check_83f3af86cb9d_18 : Rule := ⟨.direct, "同业协会和商会的行为", "", "排斥、限制正当的商业竞争"⟩
theorem rule_83f3af86cb9d_18 (e : Evidence) :
    review check_83f3af86cb9d_18 e = .conflict ↔ conflictFacts check_83f3af86cb9d_18 e :=
  conflict_iff check_83f3af86cb9d_18 e
example : tests check_83f3af86cb9d_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济南高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee
原文节选
第四十三条（节选）　高新区管委会提供给高新技术企业的配套住房不得出售或者转租。
直接禁止行为
-/
def check_83f3af86cb9d_43 : Rule := ⟨.direct, "高新区管委会提供给高新技术企业的配套住房", "", "出售或者转租"⟩
theorem rule_83f3af86cb9d_43 (e : Evidence) :
    review check_83f3af86cb9d_43 e = .conflict ↔ conflictFacts check_83f3af86cb9d_43 e :=
  conflict_iff check_83f3af86cb9d_43 e
example : tests check_83f3af86cb9d_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
