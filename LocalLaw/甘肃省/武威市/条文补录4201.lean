import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《武威市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a066984f8119cc
原文节选
第四十五条（节选）　有下列情形之一的单位和个人，市、县（区）人民政府应当予以表彰或者奖励：（一）计划用水户在节约用水、减少水资源消耗方面取得显著成效的；（二）公共供水企业供水损耗显著低于国家标准的；（三）在非常规水源利用中做出显著成绩的；（四）在研究推广节水技术、工艺、设备、产品等方面做出突出贡献的；（五）在节水服务方面做出突出贡献的；（六）其他应当予以表彰或者奖励的情形。
列举情形择一核对
-/
def check_4e54edfe860c_45 : Rule := ⟨"有", "下列情形之一的单位和个人，市、县（区）人民政府应当予以表彰或者奖励",
    "计划用水户在节约用水、减少水资源消耗方面取得显著成效的", "公共供水企业供水损耗显著低于国家标准的", ["在非常规水源利用中做出显著成绩的", "在研究推广节水技术、工艺、设备、产品等方面做出突出贡献的", "在节水服务方面做出突出贡献的", "其他应当予以表彰或者奖励的情形"], some "其他应当予以表彰或者奖励的情形"⟩
theorem rule_4e54edfe860c_45 (e : Evidence) :
    review check_4e54edfe860c_45 e = .triggered ↔ hit check_4e54edfe860c_45 e :=
  hit_iff check_4e54edfe860c_45 e
example : tests check_4e54edfe860c_45 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
