import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《威海市传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a166bef18f4dc4
原文节选
第三十一条（节选）　鼓励社会资本参与海草床修复和可持续采收，禁止破坏性采收和过度采集。
直接禁止行为
-/
def check_820066c043cf_31 : Rule := ⟨.direct, "鼓励社会资本参与海草床修复和可持续采收，", "", "破坏性采收和过度采集"⟩
theorem rule_820066c043cf_31 (e : Evidence) :
    review check_820066c043cf_31 e = .conflict ↔ conflictFacts check_820066c043cf_31 e :=
  conflict_iff check_820066c043cf_31 e
example : tests check_820066c043cf_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《威海市停车管理和服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a58e85a25cd
原文节选
第二十二条（节选）　规划建设的停车场不得擅自停止使用或者改作他用。
擅自行为限制
-/
def check_b1f0c753829c_22 : Rule := ⟨.unilateral, "规划建设的停车场", "擅自", "停止使用或者改作他用"⟩
theorem rule_b1f0c753829c_22 (e : Evidence) :
    review check_b1f0c753829c_22 e = .conflict ↔ conflictFacts check_b1f0c753829c_22 e :=
  conflict_iff check_b1f0c753829c_22 e
example : tests check_b1f0c753829c_22 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《威海市停车管理和服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a58e85a25cd
原文节选
第三十二条（节选）　禁止占用消防通道。
直接禁止行为
-/
def check_b1f0c753829c_32 : Rule := ⟨.direct, "", "", "占用消防通道"⟩
theorem rule_b1f0c753829c_32 (e : Evidence) :
    review check_b1f0c753829c_32 e = .conflict ↔ conflictFacts check_b1f0c753829c_32 e :=
  conflict_iff check_b1f0c753829c_32 e
example : tests check_b1f0c753829c_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《威海市刘公岛保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240529035fa3
原文节选
第二十条（节选）　禁止破坏野生动物重要繁殖区和栖息地。
直接禁止行为
-/
def check_c4c35e0d212c_20 : Rule := ⟨.direct, "", "", "破坏野生动物重要繁殖区和栖息地"⟩
theorem rule_c4c35e0d212c_20 (e : Evidence) :
    review check_c4c35e0d212c_20 e = .conflict ↔ conflictFacts check_c4c35e0d212c_20 e :=
  conflict_iff check_c4c35e0d212c_20 e
example : tests check_c4c35e0d212c_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《威海市刘公岛保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240529035fa3
原文节选
第二十四条（节选）　禁止在岛上以任何方式处理垃圾。
直接禁止行为
-/
def check_c4c35e0d212c_24 : Rule := ⟨.direct, "", "", "在岛上以任何方式处理垃圾"⟩
theorem rule_c4c35e0d212c_24 (e : Evidence) :
    review check_c4c35e0d212c_24 e = .conflict ↔ conflictFacts check_c4c35e0d212c_24 e :=
  conflict_iff check_c4c35e0d212c_24 e
example : tests check_c4c35e0d212c_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《威海市危险废物管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02406928c68ed
原文节选
第十四条（节选）　禁止将危险废物混入非危险废物中收集、贮存、运输和处置。
直接禁止行为
-/
def check_95c2a9fe0e96_14 : Rule := ⟨.direct, "", "", "将危险废物混入非危险废物中收集、贮存、运输和处置"⟩
theorem rule_95c2a9fe0e96_14 (e : Evidence) :
    review check_95c2a9fe0e96_14 e = .conflict ↔ conflictFacts check_95c2a9fe0e96_14 e :=
  conflict_iff check_95c2a9fe0e96_14 e
example : tests check_95c2a9fe0e96_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《威海市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240333d868c5
原文节选
第二十九条（节选）　禁止在沿海国家特殊保护林带内从事开发建设、生产经营活动。
直接禁止行为
-/
def check_aa6d0d64f364_29 : Rule := ⟨.direct, "", "", "在沿海国家特殊保护林带内从事开发建设、生产经营活动"⟩
theorem rule_aa6d0d64f364_29 (e : Evidence) :
    review check_aa6d0d64f364_29 e = .conflict ↔ conflictFacts check_aa6d0d64f364_29 e :=
  conflict_iff check_aa6d0d64f364_29 e
example : tests check_aa6d0d64f364_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《威海市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240333d868c5
原文节选
第四十七条（节选）　禁止利用国有文物保护单位、历史建筑、公园等公共资源以出租、出借、合作等形式设立高档餐饮、休闲、健身、美容、娱乐、住宿、接待等私人会所。
直接禁止行为
-/
def check_aa6d0d64f364_47 : Rule := ⟨.direct, "", "", "利用国有文物保护单位、历史建筑、公园等公共资源以出租、出借、合作等形式设立高档餐饮、休闲、健身、美容、娱乐、住宿、接待等私人会所"⟩
theorem rule_aa6d0d64f364_47 (e : Evidence) :
    review check_aa6d0d64f364_47 e = .conflict ↔ conflictFacts check_aa6d0d64f364_47 e :=
  conflict_iff check_aa6d0d64f364_47 e
example : tests check_aa6d0d64f364_47 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《威海市居民养老服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170763fd345023a
原文节选
第十七条（节选）　禁止挤占和挪用养老服务设施用房、用地。
直接禁止行为
-/
def check_f9d788f9021c_17 : Rule := ⟨.direct, "", "", "挤占和挪用养老服务设施用房、用地"⟩
theorem rule_f9d788f9021c_17 (e : Evidence) :
    review check_f9d788f9021c_17 e = .conflict ↔ conflictFacts check_f9d788f9021c_17 e :=
  conflict_iff check_f9d788f9021c_17 e
example : tests check_f9d788f9021c_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《威海市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b7ef611f3bea
原文节选
第二十六条（节选）　山体修复治理不得对周边区域的生态环境造成再破坏。
直接禁止行为
-/
def check_59c3e7be575d_26 : Rule := ⟨.direct, "山体修复治理", "", "对周边区域的生态环境造成再破坏"⟩
theorem rule_59c3e7be575d_26 (e : Evidence) :
    review check_59c3e7be575d_26 e = .conflict ↔ conflictFacts check_59c3e7be575d_26 e :=
  conflict_iff check_59c3e7be575d_26 e
example : tests check_59c3e7be575d_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《威海市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c7dc6cc50bed
原文节选
第二十三条（节选）　关爱、尊重英雄、烈士、军人及其家属，不得以任何形式侮辱英雄、烈士和军人。
直接禁止行为
-/
def check_7605d4e0e6dc_23 : Rule := ⟨.direct, "关爱、尊重英雄、烈士、军人及其家属，", "", "以任何形式侮辱英雄、烈士和军人"⟩
theorem rule_7605d4e0e6dc_23 (e : Evidence) :
    review check_7605d4e0e6dc_23 e = .conflict ↔ conflictFacts check_7605d4e0e6dc_23 e :=
  conflict_iff check_7605d4e0e6dc_23 e
example : tests check_7605d4e0e6dc_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《威海市森林防火规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7a69306605b
原文节选
第二十条（节选）　不得编造、传播虚假的森林火情信息。
直接禁止行为
-/
def check_58940e2b3e6b_20 : Rule := ⟨.direct, "", "", "编造、传播虚假的森林火情信息"⟩
theorem rule_58940e2b3e6b_20 (e : Evidence) :
    review check_58940e2b3e6b_20 e = .conflict ↔ conflictFacts check_58940e2b3e6b_20 e :=
  conflict_iff check_58940e2b3e6b_20 e
example : tests check_58940e2b3e6b_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《威海市气瓶安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb018635325f8b26d3
原文节选
第二十条（节选）　禁止安装液化天然气气瓶的机动车驶入或者停放在建筑物内的停车场（库）等封闭空间。
直接禁止行为
-/
def check_1dd54055c470_20 : Rule := ⟨.direct, "", "", "安装液化天然气气瓶的机动车驶入或者停放在建筑物内的停车场（库）等封闭空间"⟩
theorem rule_1dd54055c470_20 (e : Evidence) :
    review check_1dd54055c470_20 e = .conflict ↔ conflictFacts check_1dd54055c470_20 e :=
  conflict_iff check_1dd54055c470_20 e
example : tests check_1dd54055c470_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
原文节选
第十九条（节选）　任何人不得干涉船长在职权范围内的独立决定权。
直接禁止行为
-/
def check_8fc48d1f0467_19 : Rule := ⟨.direct, "任何人", "", "干涉船长在职权范围内的独立决定权"⟩
theorem rule_8fc48d1f0467_19 (e : Evidence) :
    review check_8fc48d1f0467_19 e = .conflict ↔ conflictFacts check_8fc48d1f0467_19 e :=
  conflict_iff check_8fc48d1f0467_19 e
example : tests check_8fc48d1f0467_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
原文节选
第二十二条（节选）　禁止船舶、海上设施在其检验证书核定的航区之外航行和作业。
直接禁止行为
-/
def check_8fc48d1f0467_22 : Rule := ⟨.direct, "", "", "船舶、海上设施在其检验证书核定的航区之外航行和作业"⟩
theorem rule_8fc48d1f0467_22 (e : Evidence) :
    review check_8fc48d1f0467_22 e = .conflict ↔ conflictFacts check_8fc48d1f0467_22 e :=
  conflict_iff check_8fc48d1f0467_22 e
example : tests check_8fc48d1f0467_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
原文节选
第二十三条（节选）　禁止无船员适任证书或者其他有效驾驶证件的人员驾驶机动船舶。
直接禁止行为
-/
def check_8fc48d1f0467_23 : Rule := ⟨.direct, "", "", "无船员适任证书或者其他有效驾驶证件的人员驾驶机动船舶"⟩
theorem rule_8fc48d1f0467_23 (e : Evidence) :
    review check_8fc48d1f0467_23 e = .conflict ↔ conflictFacts check_8fc48d1f0467_23 e :=
  conflict_iff check_8fc48d1f0467_23 e
example : tests check_8fc48d1f0467_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
原文节选
第二十四条（节选）　禁止在航道、锚地、交通管制区、安全作业区等水域从事养殖、捕捞等活动。
直接禁止行为
-/
def check_8fc48d1f0467_24 : Rule := ⟨.direct, "", "", "在航道、锚地、交通管制区、安全作业区等水域从事养殖、捕捞等活动"⟩
theorem rule_8fc48d1f0467_24 (e : Evidence) :
    review check_8fc48d1f0467_24 e = .conflict ↔ conflictFacts check_8fc48d1f0467_24 e :=
  conflict_iff check_8fc48d1f0467_24 e
example : tests check_8fc48d1f0467_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《威海市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024047df768ce
原文节选
第二十一条（节选）　海岸带陆域范围内禁止规模化畜禽养殖及新增畜禽养殖专业户。
直接禁止行为
-/
def check_329ec2c4b1d8_21 : Rule := ⟨.direct, "海岸带陆域范围内", "", "规模化畜禽养殖及新增畜禽养殖专业户"⟩
theorem rule_329ec2c4b1d8_21 (e : Evidence) :
    review check_329ec2c4b1d8_21 e = .conflict ↔ conflictFacts check_329ec2c4b1d8_21 e :=
  conflict_iff check_329ec2c4b1d8_21 e
example : tests check_329ec2c4b1d8_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《威海市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024047df768ce
原文节选
第三十二条（节选）　严禁损毁沿海防护林。
直接禁止行为
-/
def check_329ec2c4b1d8_32 : Rule := ⟨.direct, "", "", "损毁沿海防护林"⟩
theorem rule_329ec2c4b1d8_32 (e : Evidence) :
    review check_329ec2c4b1d8_32 e = .conflict ↔ conflictFacts check_329ec2c4b1d8_32 e :=
  conflict_iff check_329ec2c4b1d8_32 e
example : tests check_329ec2c4b1d8_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《威海市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d725a00a6b
原文节选
第十八条（节选）　海洋牧场的开发、建设和经营，不得影响船舶正常航行安全和其他公共设施安全。
直接禁止行为
-/
def check_d5cae19aab85_18 : Rule := ⟨.direct, "海洋牧场的开发、建设和经营，", "", "影响船舶正常航行安全和其他公共设施安全"⟩
theorem rule_d5cae19aab85_18 (e : Evidence) :
    review check_d5cae19aab85_18 e = .conflict ↔ conflictFacts check_d5cae19aab85_18 e :=
  conflict_iff check_d5cae19aab85_18 e
example : tests check_d5cae19aab85_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《威海市生活垃圾资源化利用规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02405d73f7d8d
原文节选
第十七条（节选）　禁止任何单位或者个人将厨余垃圾及其加工物用于食品生产加工。
直接禁止行为
-/
def check_4bcd00716b3e_17 : Rule := ⟨.direct, "", "", "任何单位或者个人将厨余垃圾及其加工物用于食品生产加工"⟩
theorem rule_4bcd00716b3e_17 (e : Evidence) :
    review check_4bcd00716b3e_17 e = .conflict ↔ conflictFacts check_4bcd00716b3e_17 e :=
  conflict_iff check_4bcd00716b3e_17 e
example : tests check_4bcd00716b3e_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第三十五条（节选）　没有预留位置的，安装外置设施设备不得妨碍他人正常生活。
直接禁止行为
-/
def check_a351da003a05_35 : Rule := ⟨.direct, "没有预留位置的，安装外置设施设备", "", "妨碍他人正常生活"⟩
theorem rule_a351da003a05_35 (e : Evidence) :
    review check_a351da003a05_35 e = .conflict ↔ conflictFacts check_a351da003a05_35 e :=
  conflict_iff check_a351da003a05_35 e
example : tests check_a351da003a05_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第四十二条（节选）　车辆停放不得长期占用公共免费停车泊位或者公共区域。
直接禁止行为
-/
def check_a351da003a05_42 : Rule := ⟨.direct, "车辆停放", "", "长期占用公共免费停车泊位或者公共区域"⟩
theorem rule_a351da003a05_42 (e : Evidence) :
    review check_a351da003a05_42 e = .conflict ↔ conflictFacts check_a351da003a05_42 e :=
  conflict_iff check_a351da003a05_42 e
example : tests check_a351da003a05_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第五十六条（节选）　禁止任何单位和个人将自用垃圾容器沿街摆放。
直接禁止行为
-/
def check_a351da003a05_56 : Rule := ⟨.direct, "", "", "任何单位和个人将自用垃圾容器沿街摆放"⟩
theorem rule_a351da003a05_56 (e : Evidence) :
    review check_a351da003a05_56 e = .conflict ↔ conflictFacts check_a351da003a05_56 e :=
  conflict_iff check_a351da003a05_56 e
example : tests check_a351da003a05_56 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
